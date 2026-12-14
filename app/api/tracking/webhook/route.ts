export const dynamic = "force-dynamic";
import { NextResponse } from "next/server";
import prisma from "../../../../lib/prisma";

export async function POST(req: Request) {
  try {
    // Always return 200 so Biteship verification pings pass and retries stop.
    let body: any = {};
    try {
      const text = await req.text();
      if (text) body = JSON.parse(text);
    } catch {
    }

    console.log("[Biteship Webhook] Received:", JSON.stringify(body));

    const orderId = body?.order_id;
    const status = body?.status;
    const waybillId = body?.waybill_id;

    if (orderId) {
      try {
        await prisma.order.updateMany({
          where: { biteshipOrderId: orderId },
          data: {
            biteshipStatus: status ?? undefined,
            biteshipWaybillId: waybillId ?? undefined,
          },
        });
        console.log(`[Biteship Webhook] Order ${orderId} updated: status=${status}, waybill=${waybillId}`);
      } catch (dbErr: any) {
        console.error("[Biteship Webhook] DB update error:", dbErr?.message);
      }
    }

    return NextResponse.json({ success: true }, { status: 200 });
  } catch (error: any) {
    console.error("[Biteship Webhook] Error:", error?.message);
    return NextResponse.json({ success: true }, { status: 200 });
  }
}
