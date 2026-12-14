--
-- PostgreSQL database dump
--

\restrict copAN2k2MuQutrhSsw8gk1flOcarAhS100a4JShA1ZVIpPyjfMJsLIvfYdFPElw

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


--
-- Name: Role; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."Role" AS ENUM (
    'USER',
    'ADMIN'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Blog; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Blog" (
    id text NOT NULL,
    title text NOT NULL,
    slug text NOT NULL,
    excerpt text,
    content text NOT NULL,
    image text,
    author text,
    "isPublished" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


--
-- Name: CartItem; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."CartItem" (
    id text NOT NULL,
    quantity integer DEFAULT 1 NOT NULL,
    "userId" text NOT NULL,
    "productId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


--
-- Name: LinkItem; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."LinkItem" (
    id text NOT NULL,
    title text NOT NULL,
    url text NOT NULL,
    "iconType" text DEFAULT 'default'::text,
    "order" integer DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


--
-- Name: Order; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Order" (
    id text NOT NULL,
    "biteshipOrderId" text,
    "biteshipWaybillId" text,
    "biteshipStatus" text DEFAULT 'waiting_payment'::text,
    "courierCompany" text NOT NULL,
    "courierServiceName" text NOT NULL,
    "shippingCost" integer NOT NULL,
    "recipientName" text NOT NULL,
    "recipientPhone" text NOT NULL,
    "recipientEmail" text NOT NULL,
    "recipientAddress" text NOT NULL,
    "recipientAreaId" text NOT NULL,
    "recipientAreaName" text NOT NULL,
    "recipientPostalCode" text,
    "itemsJson" text NOT NULL,
    subtotal integer NOT NULL,
    total integer NOT NULL,
    "userId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "paidAt" timestamp(3) without time zone,
    "paymentMethod" text,
    "paymentStatus" text DEFAULT 'PENDING'::text NOT NULL,
    "paymentUrl" text,
    "xenditInvoiceId" text,
    "courierServiceCode" text DEFAULT ''::text NOT NULL,
    "destinationLat" double precision,
    "destinationLng" double precision
);


--
-- Name: PasswordResetToken; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PasswordResetToken" (
    id text NOT NULL,
    email text NOT NULL,
    token text NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: Product; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Product" (
    id text NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    price numeric(10,2) NOT NULL,
    weight integer DEFAULT 300 NOT NULL,
    image text NOT NULL,
    category text,
    rating integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


--
-- Name: Promo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Promo" (
    id text NOT NULL,
    title text NOT NULL,
    description text,
    image text,
    "discountPct" integer DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "startDate" timestamp(3) without time zone,
    "endDate" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    categories text,
    code text,
    "minOrder" integer DEFAULT 0 NOT NULL,
    "productIds" text,
    type text DEFAULT 'ALL'::text NOT NULL
);


--
-- Name: User; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."User" (
    id text NOT NULL,
    name text,
    email text NOT NULL,
    password text,
    phone text,
    address text,
    "areaId" text,
    "areaName" text,
    role public."Role" DEFAULT 'USER'::public."Role" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isVerified" boolean DEFAULT false NOT NULL
);


--
-- Name: VerificationToken; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."VerificationToken" (
    id text NOT NULL,
    email text NOT NULL,
    code text NOT NULL,
    "expiresAt" timestamp(3) without time zone NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: WishlistItem; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."WishlistItem" (
    id text NOT NULL,
    "userId" text NOT NULL,
    "productId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Data for Name: Blog; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Blog" (id, title, slug, excerpt, content, image, author, "isPublished", "createdAt", "updatedAt") FROM stdin;
blog_1778062184172	Autocare Itu Bukan Hanya Sekedar Cuci Mobil	autocare-itu-bukan-sekedar-cuci-mobil	Autocare sering dianggap hal sepele oleh banyak orang. Padahal, Autocare bukan cuma soal mobil terlihat kinclong di luar, tapi juga soal menjaga performa, keamanan, dan umur kendaraan supaya tetap prima.	<h1>Autocare Menjaga Performa Mobil Tetap Maksimal</h1><p class="ql-align-center"><img src="https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778140527612-icmvqtv.jpeg" style="width: 50%; max-width: 100%;"></p><p class="ql-align-justify"><strong>Autocare</strong> sering dianggap hal sepele oleh banyak orang. Padahal, Autocare bukan cuma soal mobil terlihat kinclong di luar, tapi juga soal menjaga performa, keamanan, dan umur kendaraan supaya tetap prima. Banyak orang baru sadar pentingnya Autocare saat mobil mulai rewel, suara mesin aneh, atau biaya servis mendadak membengkak. Nah, daripada menunggu masalah datang, lebih baik mulai peduli dari sekarang.</p><p class="ql-align-justify"><br></p><p class="ql-align-justify">Mobil yang dirawat dengan baik jelas lebih nyaman dipakai sehari-hari. Mau dipakai kerja, liburan, atau sekadar ngopi sore, semuanya terasa lebih tenang kalau kendaraan dalam kondisi optimal. Itulah kenapa Autocare jadi hal penting yang nggak boleh diabaikan.</p><p class="ql-align-justify"><br></p><p class="ql-align-justify">Banyak orang fokus pada tampilan luar mobil, tapi lupa kalau bagian paling penting justru ada di dalamnya. Mesin, oli, rem, ban, hingga sistem pendingin harus selalu dicek secara rutin. Inilah inti dari Autocare yang sebenarnya. Kalau perawatan dilakukan secara teratur, mobil akan tetap responsif dan nyaman digunakan. Dan berikut beberapa manfaatnya:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Mesin lebih awet dan tidak cepat rusak</strong></p><p class="ql-align-justify">Rutin ganti oli dan pengecekan mesin membantu mengurangi gesekan berlebih yang bisa menyebabkan kerusakan besar.</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Konsumsi bahan bakar jadi lebih hemat</strong></p><p class="ql-align-justify">Mobil yang sehat biasanya bekerja lebih efisien, jadi bahan bakar tidak cepat habis sia-sia.</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Risiko mogok mendadak berkurang</strong></p><p class="ql-align-justify">Nggak ada yang lebih ngeselin daripada mobil mogok di tengah jalan. Dengan Autocare rutin, masalah seperti ini bisa dicegah.</p><p class="ql-align-justify">Autocare membantu kamu menghindari biaya besar di kemudian hari. Karena jujur aja, servis kecil jauh lebih murah dibanding harus turun mesin.</p><p class="ql-align-justify"><br></p><h2>Autocare Membuat Mobil Lebih Aman Digunakan</h2><p class="ql-align-center"><img src="https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778140930714-9odk6k5.jpeg" alt="Perawatan Ban" style="width: 50%; max-width: 100%;"></p><p class="ql-align-justify">Selain performa, faktor keamanan juga jadi alasan kuat kenapa Autocare itu wajib. Mobil yang terlihat normal belum tentu benar-benar aman dipakai setiap hari. Misalnya rem yang mulai aus, ban yang sudah tipis, atau lampu yang kurang terang. Hal-hal kecil seperti ini sering dianggap sepele, padahal dampaknya bisa serius. Beberapa bagian penting yang wajib masuk dalam Autocare antara lain:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Sistem pengereman</strong></p><p class="ql-align-justify">Pastikan kampas rem dan minyak rem selalu dalam kondisi baik agar pengereman tetap maksimal.</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Kondisi ban</strong></p><p class="ql-align-justify">Ban yang sehat punya grip lebih baik di jalan dan mengurangi risiko tergelincir.</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Lampu dan kelistrikan</strong></p><p class="ql-align-justify">Lampu utama, sein, dan lampu rem wajib berfungsi sempurna untuk keselamatan berkendara.</p><p class="ql-align-justify">Autocare bukan cuma soal kenyamanan, tapi juga soal menjaga keselamatan kamu dan orang lain di jalan. Jadi jangan tunggu ada masalah dulu baru panik.</p><p class="ql-align-justify"><br></p><h2>Autocare Menjaga Nilai Jual Mobil Tetap Tinggi</h2><p class="ql-align-center"><img src="https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778141119469-b1ljz6s.jpeg" alt="coating kaca" style="width: 50%; max-width: 100%;"></p><p class="ql-align-justify">Nah, ini yang sering terlupakan. Mobil yang rutin dirawat biasanya punya nilai jual yang jauh lebih bagus dibanding mobil yang asal pakai tanpa perhatian. Calon pembeli pasti lebih tertarik pada kendaraan yang punya riwayat servis jelas, interior bersih, mesin halus, dan bodi terawat. Di sinilah Autocare berperan besar. Dan beberapa hal yang memengaruhi nilai jual mobil, yakni:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Riwayat servis rutin</strong></p><p class="ql-align-justify">Ini jadi bukti kalau mobil dirawat dengan serius, bukan dipakai sembarangan.</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Tampilan interior dan eksterior</strong></p><p class="ql-align-justify">Mobil bersih dan terawat selalu memberi kesan lebih meyakinkan.</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Kondisi mesin dan kaki-kaki</strong></p><p class="ql-align-justify">Pembeli berpengalaman pasti langsung mengecek bagian ini sebelum deal.</p><p class="ql-align-justify"><br></p><p class="ql-align-justify">Autocare bisa dianggap sebagai investasi jangka panjang. Kamu bukan hanya menjaga kendaraan hari ini, tapi juga melindungi nilai aset di masa depan.</p><p class="ql-align-justify">Kalau kamu merasa ribet mengurus semua sendiri, sekarang sudah banyak layanan profesional yang bisa membantu. Salah satunya adalah <a href="https://otobi.id/" rel="noopener noreferrer" target="_blank">otobi.id</a> yang menyediakan solusi perawatan mobil dengan layanan praktis, terpercaya, dan sesuai kebutuhan kendaraan kamu. Mulai dari servis rutin sampai pengecekan detail, semuanya bisa ditangani dengan lebih mudah.</p><p class="ql-align-justify"><br></p><p class="ql-align-justify">Autocare itu bukan tren sesaat, tapi kebiasaan penting yang seharusnya jadi prioritas setiap pemilik kendaraan. Jangan tunggu mobil rusak dulu baru peduli. Dengan Autocare yang rutin, kamu bisa menikmati perjalanan yang lebih aman, nyaman, dan hemat biaya. Jadi, kalau kamu ingin mobil tetap prima dan nggak gampang bikin drama di jalan, sekarang saatnya mulai serius dengan Autocare bersama <a href="https://otobi.id/" rel="noopener noreferrer" target="_blank">otobi.id</a>.</p><p><br></p>	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778140636385-gd46klu.jpeg	Admin	t	2026-05-06 10:09:44.18	2026-05-07 08:08:19.418
blog_1778221232257	Pembersih Jamur Kaca Mobil Biar Kinclong dan Nggak Kusam	pembersih-jamur-kaca-mobil-biar-kinclong-lagi-nggak-kusam-dan-bikin-kesal	Pernah nggak sih kamu merasa kaca mobil terlihat kusam padahal baru saja dicuci? Biasanya masalah ini bukan karena debu biasa, tapi karena jamur yang menempel di permukaan kaca. Nah, di sinilah pentingnya pembersih jamur kaca mobil untuk mengembalikan tampilan kaca jadi bening, bersih, dan enak dipandang.	<p class="ql-align-justify">Pernah nggak sih kamu merasa kaca mobil terlihat kusam padahal baru saja dicuci? Biasanya masalah ini bukan karena debu biasa, tapi karena jamur yang menempel di permukaan kaca. Nah, di sinilah pentingnya <strong>pembersih jamur kaca mobil</strong> untuk mengembalikan tampilan kaca jadi bening, bersih, dan enak dipandang. Banyak orang sering menganggap sepele masalah ini, padahal jamur kaca bisa mengganggu visibilitas saat berkendara, apalagi saat hujan atau malam hari.</p><p class="ql-align-justify">Pembersih jamur kaca mobil bukan cuma soal penampilan, tapi juga soal kenyamanan dan keamanan. Kalau dibiarkan terlalu lama, noda jamur bisa makin membandel dan sulit dibersihkan. Jadi, semakin cepat ditangani, semakin mudah juga proses perawatannya.</p><h3>Kenapa Jamur Kaca Mobil Bisa Muncul?</h3><p class="ql-align-justify">Sebelum memilih pembersih jamur kaca mobil, kamu perlu tahu dulu penyebab munculnya jamur pada kaca. Banyak orang salah paham dan mengira ini hanya bekas air biasa, padahal ada proses kimia yang bikin noda itu sulit hilang. Dan beberapa penyebab umum jamur kaca mobil antara lain:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Air hujan yang mengandung mineral tinggi</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Sisa air yang mengering tanpa dilap</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Mobil sering parkir di area lembap</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Jarang dibersihkan secara rutin</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Paparan sinar matahari setelah kaca terkena air</p><p class="ql-align-justify">Kalau kondisi ini terus terjadi, kaca mobil akan terlihat buram dan muncul bercak putih yang susah dihilangkan. Itulah kenapa penggunaan pembersih jamur kaca mobil jadi solusi penting, bukan sekadar pilihan tambahan.</p><h3>Cara Memilih Pembersih Jamur Kaca Mobil yang Tepat</h3><p class="ql-align-justify">Nggak semua produk cocok untuk semua kondisi kaca. Ada yang terlalu keras, ada juga yang justru kurang efektif. Supaya hasilnya maksimal, kamu perlu lebih teliti saat memilih pembersih jamur kaca mobil. Lalu, berikut beberapa hal yang perlu kamu perhatikan:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Pilih produk khusus untuk kaca mobil, bukan pembersih serbaguna</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Pastikan aman untuk lapisan kaca film</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Cek kandungan bahan aktifnya agar tidak merusak permukaan</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Pilih yang mudah diaplikasikan tanpa alat ribet</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Cari produk dengan ulasan positif dari pengguna lain</p><p class="ql-align-justify">Produk yang bagus biasanya mampu mengangkat kerak ringan sampai sedang tanpa membuat kaca jadi baret. Jangan asal pilih hanya karena murah, karena hasil akhirnya bisa bikin rugi sendiri. Selain itu, penting juga untuk memperhatikan cara penyimpanan dan masa pakai produk.</p><p class="ql-align-justify">Pembersih jamur kaca mobil yang sudah terlalu lama disimpan atau terkena panas berlebihan biasanya mengalami penurunan kualitas. Akibatnya, hasil pembersihan jadi kurang maksimal dan justru membuat noda tetap menempel. Jadi, sebelum membeli, cek juga tanggal produksi serta pastikan produk disimpan dengan baik agar performanya tetap optimal saat digunakan.</p><h3>Pake Otobi Glass Polish Pembersih Jamur Kaca</h3><p class="ql-align-justify">Kalau kamu cari pembersih jamur kaca yang ampuh, pilih Otobi <a href="https://otobi.id/products/prod_1776753552693" rel="noopener noreferrer" target="_blank">glass polish</a>. Mengandung bahan dasar Cerium Oxide, sangat ampuh untuk membersihkan kerak dan jamur di kaca.</p><p class="ql-align-justify">Di sinilah <a href="https://otobi.id/" rel="noopener noreferrer" target="_blank">otobi.id</a> bisa jadi solusi buat kamu. Dengan berbagai macam pilihan produk perawatan mobil yang profesional, kamu nggak perlu repot menghadapi jamur kaca yang membandel. </p><p class="ql-align-justify">Jadi, jangan tunggu sampai kaca mobil makin kusam dan mengganggu perjalananmu. Gunakan pembersih jamur kaca mobil yang tepat dan lakukan perawatan rutin agar mobil selalu tampil maksimal. Kalau ingin hasil yang lebih cepat, aman, dan memuaskan, langsung saja kunjungi website otobi.id untuk solusi perawatan mobil terbaik. Karena pembersih jamur kaca mobil yang efektif bukan cuma bikin kaca bersih, tapi juga bikin pengalaman berkendara jauh lebih nyaman.</p><p><br></p>	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778220947063-nppatpo.jpeg	Admin	f	2026-05-08 06:20:32.26	2026-05-08 09:11:49.165
blog_1778236576671	Cari Detailing Mobil Jakarta Barat? Yuk Bikin Mobil Kinclong Maksimal Bareng OTOBI	cari-detailing-mobil-jakarta-barat	Kalau kamu lagi cari detailing mobil Jakarta Barat yang hasilnya benar-benar memuaskan, berarti kamu ada di tempat yang pas, karena kita akan berikan rekomendasi terbaiknya. 	<p class="ql-align-justify">Kalau kamu lagi cari <strong>detailing mobil Jakarta Barat</strong> yang hasilnya benar-benar memuaskan, berarti kamu ada di tempat yang pas, karena kita akan berikan rekomendasi terbaiknya. Banyak orang mengira cuci mobil biasa sudah cukup, padahal detailing itu jauh lebih lengkap. </p><p class="ql-align-justify">Mulai dari membersihkan bagian eksterior, interior, sampai menjaga kondisi cat agar tetap mengilap seperti baru. Nah, buat kamu yang ingin mobil selalu tampil bersih, wangi, dan nyaman dipakai setiap hari, Otobi detailing studio jadi pilihan yang wajib dipertimbangkan.</p><p class="ql-align-justify">Detailing mobil bukan cuma soal penampilan, tapi juga soal perawatan jangka panjang. Mobil yang rutin dirawat akan lebih awet, nyaman dipakai, dan tentu punya nilai jual yang lebih tinggi. Karena itu, memilih layanan detailing mobil Jakarta Barat yang profesional jadi langkah penting.</p><h3>Kenapa Detailing Mobil Itu Penting?</h3><p class="ql-align-justify">Banyak pemilik mobil masih menganggap detailing hanyalah versi mahal dari cuci mobil biasa. Padahal, kenyataannya jauh berbeda. Detailing adalah proses perawatan menyeluruh yang fokus pada kebersihan, perlindungan, dan estetika kendaraan.</p><p class="ql-align-justify">Beberapa manfaat detailing mobil yang wajib kamu tahu:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Membersihkan noda membandel yang tidak bisa hilang dengan cuci biasa</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Menjaga lapisan cat mobil tetap mengilap dan terlindungi</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Menghilangkan bau tidak sedap di dalam kabin</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Membuat interior lebih higienis dan nyaman</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Menjaga harga jual mobil tetap tinggi</p><p class="ql-align-justify">Dengan detailing mobil Jakarta Barat yang tepat, mobil kamu bukan cuma bersih di luar, tapi juga terasa fresh dari dalam. Ini penting banget apalagi kalau mobil dipakai setiap hari untuk kerja, antar keluarga, atau perjalanan jauh.</p><h3>Kenapa Harus Pilih Otobi Detailing Studio?</h3><p class="ql-align-center"><img src="https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778236312518-50iprpp.jpeg" alt="detailing mobil jakarta barat" style="width: 50%; max-width: 100%;"></p><p class="ql-align-justify">Sekarang banyak tempat detailing, tapi tidak semuanya memberikan hasil yang maksimal. Ada yang asal cepat selesai, ada juga yang kurang teliti saat membersihkan bagian detail seperti sela jok, plafon, atau area mesin. Nah, di sinilah Otobi punya nilai lebih.</p><p class="ql-align-justify">Otobi Detailing Studio dikenal sebagai solusi detailing mobil Jakarta Barat yang mengutamakan kualitas kerja dan kepuasan pelanggan. Timnya berpengalaman, alat yang digunakan modern, dan produk perawatannya juga berkualitas.</p><p class="ql-align-justify">Beberapa alasan kenapa banyak orang memilih Otobi:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Pengerjaan detail dan tidak asal bersih</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Teknisi berpengalaman dan paham kondisi mobil</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Produk aman untuk cat dan interior kendaraan</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Harga masuk akal dengan hasil premium</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Pelayanan ramah dan proses transparan</p><p class="ql-align-justify">Bukan cuma mobil harian, kendaraan premium juga butuh penanganan yang tepat. Karena itu, detailing mobil Jakarta Barat dari Otobi cocok untuk berbagai jenis kendaraan, mulai dari city car sampai SUV.</p><h3>Layanan Detailing Apa Saja yang Bisa Kamu Dapatkan?</h3><p class="ql-align-justify">Sebelum memilih tempat detailing, penting buat tahu layanan apa saja yang ditawarkan. Jangan sampai kamu bayar mahal tapi ternyata hanya dapat cuci standar. Di Otobi.id, perawatan mobil dilakukan lebih lengkap dan terstruktur. Beberapa layanan unggulan yang tersedia antara lain:</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Exterior detailing untuk membersihkan body mobil secara menyeluruh</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Interior detailing untuk kabin yang lebih bersih dan bebas debu</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Engine bay cleaning agar ruang mesin tetap rapi</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Polishing untuk mengurangi baret halus pada cat</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Coating protection agar cat mobil lebih tahan lama</p><p class="ql-align-justify">·&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Pembersihan kaca dan jamur kaca mobil</p><p class="ql-align-justify">Semua proses detailing mobil Jakarta Barat dilakukan dengan perhatian pada detail kecil yang sering terlewat. Hasil akhirnya bukan cuma bersih, tapi juga memberi rasa puas saat melihat mobil kembali seperti baru keluar dari showroom.</p><p class="ql-align-justify">Kalau mobil kamu mulai kusam, interior terasa pengap, atau kaca mulai berjamur, itu tandanya sudah waktunya perawatan serius. Jangan tunggu sampai kerusakan makin parah dan biaya perbaikannya jadi lebih besar.</p><p class="ql-align-justify">Memilih detailing mobil Jakarta Barat bukan soal mencari yang paling murah, tapi yang benar-benar paham cara merawat kendaraan dengan benar. <a href="https://www.instagram.com/otobidetailingstudio/" rel="noopener noreferrer" target="_blank">Otobi detailing studio</a> hadir sebagai solusi buat kamu yang ingin mobil tetap prima tanpa ribet. Jadi, kalau kamu ingin mobil tampil lebih bersih, nyaman, dan bernilai lebih tinggi, langsung saja percayakan ke Otobi. Untuk urusan detailing mobil Jakarta Barat, <a href="https://otobi.id/" rel="noopener noreferrer" target="_blank">Otobi </a>memang jagonya!</p><p class="ql-align-justify">&nbsp;</p><p><br></p>	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1778236446034-85teb92.jpeg	Admin	f	2026-05-08 10:36:16.679	2026-05-08 10:36:16.679
\.


--
-- Data for Name: CartItem; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."CartItem" (id, quantity, "userId", "productId", "createdAt", "updatedAt") FROM stdin;
cmold4ph8000109jjtx21oi02	1	u_1777442661818_hw2d117	prod_1777351578788	2026-04-30 10:50:30.524	2026-04-30 10:50:30.524
cmxjpwrvs0008bhp4b2cfydvq	2	u_1797037583858_wd4f1uz	prod_1777349957609	2026-12-12 01:10:04.072	2026-12-12 01:10:04.072
cmxjpwrwc0009bhp4t5fvgcxt	1	u_1797037583858_wd4f1uz	prod_1777351578788	2026-12-12 01:10:04.092	2026-12-12 01:10:04.092
cmxl8qpa6000bbhp48r9kdnan	1	admin_1775461179583	prod_1777349957609	2026-12-13 02:44:59.646	2026-12-13 02:44:59.646
\.


--
-- Data for Name: LinkItem; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."LinkItem" (id, title, url, "iconType", "order", "isActive", "createdAt", "updatedAt") FROM stdin;
cmol4yout000009jx0463hc6x	Tiktok Otobi Detailing Studio	https://www.tiktok.com/@otobi.detailing.s	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777532507917-tcvvg2f.png	4	t	2026-04-30 07:01:52.852	2026-04-30 07:01:52.852
cmol4xdyz000209jvcnvnta5f	Tiktok Otobi Auto Care	https://www.tiktok.com/@otobiautocare	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777532446857-ksp2p98.png	3	t	2026-04-30 07:00:52.091	2026-04-30 07:02:02.194
cmol4wgyc000109jvz8c9w78w	Tokopedia OTOBI	https://www.tokopedia.com/otobi	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777538380575-hpt8okx.png	2	t	2026-04-30 07:00:09.3	2026-04-30 08:39:43.269
cmol8hd2m000009jynmaway8k	Instagram Otobi Detailing Studio	https://www.instagram.com/otobidetailingstudio	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777538394382-o363p3k.png	5	t	2026-04-30 08:40:22.893	2026-04-30 08:40:22.893
cmol4tarh000009jvdgce2nse	Shopee OTOBI	https://shopee.co.id/otobistore	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777538358011-fx7zu5j.png	1	t	2026-04-30 06:57:41.309	2026-04-30 08:41:06.027
cmoc87zsm0003zcs6i0ghhafq	Website OTOBI	https://otobi.id/	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777542456139-zkqx4is.png	0	t	2026-04-24 01:23:10.198	2026-04-30 09:47:38.408
\.


--
-- Data for Name: Order; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Order" (id, "biteshipOrderId", "biteshipWaybillId", "biteshipStatus", "courierCompany", "courierServiceName", "shippingCost", "recipientName", "recipientPhone", "recipientEmail", "recipientAddress", "recipientAreaId", "recipientAreaName", "recipientPostalCode", "itemsJson", subtotal, total, "userId", "createdAt", "updatedAt", "paidAt", "paymentMethod", "paymentStatus", "paymentUrl", "xenditInvoiceId", "courierServiceCode", "destinationLat", "destinationLng") FROM stdin;
ord_1781494794094_n39ks8	6a2f740993e49672b4c4af22	\N	confirmed	sicepat	Reguler	9000	dzulfikar adam sangaji	087814111808	dzulfikar.adam07@gmail.com	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	42415	[{"id":"prod_1777349278101","title":"OTOBI Bike Chain Cleaner 100ml","price":"RP 31.500","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349273628-pgeb0t9.jpg","weight":100,"quantity":1}]	31500	40500	u_1781494558404_0h0pi4j	2026-06-15 03:39:54.142	2026-06-15 05:59:38.195	2026-06-15 05:59:29.866	QRIS	PAID	https://checkout-staging.xendit.co/web/6a2f77dc9cc85f96c7be7491	6a2f77dc9cc85f96c7be7491		\N	\N
ord_1781507394367_dmm0lg	\N	\N	waiting_payment	jne	Reguler	12000	dzulfikar adam sangaji	087814111808	dzulfikar.adam07@gmail.com	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	0	[{"id":"prod_1777349278101","title":"OTOBI Bike Chain Cleaner 100ml","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349273628-pgeb0t9.jpg","price":"RP 35.000","quantity":2}]	70000	82000	u_1781494558404_0h0pi4j	2026-06-15 07:09:54.408	2026-06-15 07:10:09.78	2026-06-15 07:10:05.991	QRIS	PAID	https://checkout-staging.xendit.co/web/6a2fa54491a293a99d8b4a87	6a2fa54491a293a99d8b4a87	reg	\N	\N
ord_1781506947490_dgsaj8	6a2fa3941642412e432d37e1	\N	confirmed	jne	Reguler	12000	dzulfikar adam sangaji	087814111808	dzulfikar.adam07@gmail.com	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	0	[{"id":"prod_1777349278101","title":"OTOBI Bike Chain Cleaner 100ml","price":"RP 31.500","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349273628-pgeb0t9.jpg","weight":100,"quantity":1}]	31500	43500	u_1781494558404_0h0pi4j	2026-06-15 07:02:27.51	2026-06-15 07:41:34.188	2026-06-15 07:02:40.579	QRIS	PAID	https://checkout-staging.xendit.co/web/6a2fa3869cc85f96c7bec069	6a2fa3869cc85f96c7bec069	reg	\N	\N
ord_1781513292425_08tgcw	\N	\N	waiting_payment	jne	Reguler	12000	dzulfikar adam sangaji	087814111808	dzulfikar.adam07@gmail.com	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	0	[{"id":"prod_1777349278101","title":"OTOBI Bike Chain Cleaner 100ml","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349273628-pgeb0t9.jpg","price":"RP 35.000","quantity":2}]	70000	82000	u_1781494558404_0h0pi4j	2026-06-15 08:48:12.468	2026-06-15 08:48:31.091	2026-06-15 08:48:27.455	OVO	PAID	https://checkout-staging.xendit.co/web/6a2fbc4e9cc85f96c7bef1b6	6a2fbc4e9cc85f96c7bef1b6	reg	\N	\N
ord_1781584572987_vdea1a	\N	\N	waiting_payment	idexpress	Reguler Half Kilo	7500	Admin Muciw	08985309450	muciw@otobi.com	jalan gelatik kav blok h no 157	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	42415	[{"id":"prod_1777278258776","title":"OTOBI Car Air Freshener Wild Berry 70ml","price":"RP 18.000","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777278252164-b39uu6x.jpg","weight":70,"quantity":1}]	18000	25500	admin_1775461179583	2026-06-16 04:36:13.046	2026-06-16 04:36:15.505	\N	\N	PENDING	https://checkout.xendit.co/web/6a30d2bf826c4fda44324b4d	6a30d2bf826c4fda44324b4d	reg_half_kilo	\N	\N
ord_1781963148102_g9jiay	\N	\N	waiting_payment	idexpress	Reguler Half Kilo	7500	dzulfikar adam sangaji	087814111808	dzulfikar.adam07@gmail.com	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	0	[{"id":"prod_1781963088537","title":"dummy_products1","price":"RP 0","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1781963084917-p5juqai.png","weight":300,"quantity":1}]	0	7500	u_1781494558404_0h0pi4j	2026-06-20 13:45:48.138	2026-06-20 13:45:51.727	\N	\N	PENDING	https://checkout.xendit.co/web/6a36998f6341d6b671e230ac	6a36998f6341d6b671e230ac	reg_half_kilo	\N	\N
ord_1781963395642_edy18c	\N	\N	waiting_payment	jnt	EZ	9000	dzulfikar adam sangaji	087814111808	dzulfikar.adam07@gmail.com	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	0	[{"id":"prod_1781963088537","title":"dummy_products1","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1781963084917-p5juqai.png","price":"RP 1","quantity":2}]	2	9002	u_1781494558404_0h0pi4j	2026-06-20 13:49:55.678	2026-06-20 13:49:57.918	\N	\N	PENDING	https://checkout.xendit.co/web/6a369a858c7bc36ac4f30a50	6a369a858c7bc36ac4f30a50	ez	\N	\N
ord_1797037852035_zx2fke	\N	\N	waiting_payment	jnt	EZ	15000	Test	6123233728371	test@gmail.com	Jl. Bandung	IDNP9IDNC22IDND2071IDZ40111	Sumur Bandung, Bandung, Jawa Barat. 40111	40111	[{"id":"prod_1777349957609","title":"OTOBI Opticoat 9H Nano Ceramic Coating 30ml","price":"RP 161.999","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349953239-yvvedia.jpg","weight":30,"quantity":2},{"id":"prod_1777351578788","title":"OTOBI Premium Polish + Correction Compound 100ml","price":"RP 108.000","image":"https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777351574117-e4f370d.jpg","weight":200,"quantity":1}]	431998	446998	u_1797037583858_wd4f1uz	2026-12-12 01:10:52.037	2026-12-12 01:10:52.995	\N	\N	PENDING	https://checkout.xendit.co/web/6b1c9f1c69e257468b039b21	6b1c9f1c69e257468b039b21	ez	\N	\N
\.


--
-- Data for Name: PasswordResetToken; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."PasswordResetToken" (id, email, token, "expiresAt", "createdAt") FROM stdin;
cmoldhedp000009jl8efomdo9	muciwadam77@gmail.com	aa163ca7dba2d1ef3928c471153c26daeca51fd2855fadfa9a33b8072f64ed0d	2026-04-30 12:00:22.663	2026-04-30 11:00:22.669
\.


--
-- Data for Name: Product; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Product" (id, title, description, price, weight, image, category, rating, "createdAt", "updatedAt") FROM stdin;
prod_1777099518511	OTOBI Glass Cleaner Pembersih Kaca 500ml	Pembersih kaca serbaguna - kaca jadi auto bening!.\n\nBUKAN pembersih jamur kaca. Untuk kaca berjamur, gunakan Glass Polish dan Glass Guard.\n\nAMMONIA FREE / tidak mengandung ammonia. Aman untuk kaca, aman untuk kaca film bagian dalam.\n\nKaca jadi bening dalam hitungan detik, dilengkapi dengan daya tolak air yang melapisi kaca sehingga kaca menjadi hydrophobic (efek daun talas).	39999.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777099512220-1s3olbu.jpg	["Perawatan Kaca","Perawatan Kendaraan"]	0	2026-04-25 06:45:18.537	2026-04-29 09:14:28.257
prod_1777100967338	OTOBI IPA Paint Degreaser Pre Wax Cleaner 250ml	Pre-coat membersihkan sisa wax atau minyak polesan dari compound (kompon) dan polish. Cocok untuk digunakan sebelum proses aplikasi nano coating, wax, atau sealant. Produk ini akan membuat coating, wax, dan sealant anda menjadi lebih merekat dan tahan lama.	55000.00	300	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777100954733-3e3ilvc.jpg	["Coating Kendaraan","Kebutuhan Poles"]	0	2026-04-25 07:09:27.339	2026-04-29 09:17:56.572
prod_1777104343330	OTOBI Brazilian Carnauba Wax Spray 250ml	Brazilian Carnauba Wax Spray - Liquid Paint Protection Cair Otobi.\n\nCarnauba Wax Terbaik! Car waxing made easy!.\n\nPengkilap Exterior Kendaraan, nge wax kendaraan jadi gampang banget!\n\n (bisa untuk puluhan pemakaian)	60000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777104337529-7o6vmb3.jpg	["Coating Kendaraan","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-25 08:05:43.33	2026-04-29 09:22:42.049
prod_1777101535581	OTOBI Waterless Wash (Cuci Mobil Tanpa Air) Wax Hydrophobic Sealant 500ml	Dengan bahan dasar polymer sealant, waterless wash kami tidak hanya mencuci kendaraan anda, tetapi akan mengkilapkan dan mem-proteksi cat kendaraan anda secara maksimal. Polymer sealant akan memberikan lubrikasi maksimal, sehingga debu dan pasir tidak akan membaret cat kendaraan anda.\n\nWaterless Wash kami juga akan menambah kepekatan warna, sekaligus kilap dan efek daun talas yang luar biasa. Waterless wash kami dapat digunakan di semua bagian mobil, baik cat, karet, kaca, maupun velg.	69000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777101527536-kcrl4v5.jpg	["Car Wash","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-25 07:18:55.582	2026-04-29 09:19:41.335
prod_1776753552693	OTOBI Glass Polish Pembersih Jamur 100ml	1 Glass Polish berbahan Cerium Oxide, sangat ampuh untuk membersihkan kerak dan jamur di kaca.	55000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777103615932-en7gc2a.jpg	["Perawatan Kaca","Perawatan Kendaraan"]	0	2026-04-21 06:39:12.714	2026-04-29 06:01:51.18
prod_1777098739568	OTOBI APC All Purpose Cleaner Pembersih Interior 250ml	Pembersih kotoran pada bagian interior atau exterior kendaraan.\n\nContoh: plafon, jok kulit, jok kain / fabric, karpet, sabuk pengaman, dashboard, dan lain-nya. \n	55000.00	300	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777098722403-lb8txb4.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-25 06:32:19.572	2026-04-29 09:14:05.053
prod_1777099885456	OTOBI Engine Degreaser 250ml	Pembersih kotoran pada bagian mesin kendaraan. \n\nKEGUNAAN:\n\n- Sangat optimal untuk membersihkan kotoran, grease, kerak, oli pada bagian mesin.\n\n- Aman digunakan pada bagian plastik, chrome, metal, selang, besi, dan karet.	50000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777099878593-z6uhbdj.jpg	["Perawatan Mesin","Perawatan Kendaraan"]	0	2026-04-25 06:51:25.46	2026-04-29 09:14:53.869
prod_1777103968582	OTOBI Water Spot Remover 250ml	Pembersih Jamur Body Water Spot Remover Kerak Jamur Mobil Motor.\n\nKEGUNAAN:\n\n- Sangat optimal untuk menghilangkan jamur dan kerak pada bodi dan kaca.\n\n- Tidak mengikis atau menimbulkan baret.	60000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777103963421-us70t79.jpg	["Perawatan Kendaraan","Perawatan Ban dan Velg","Perawatan Body"]	0	2026-04-25 07:59:28.582	2026-04-29 09:20:51.829
prod_1777105641473	OTOBI Clay Lubricant 250ml	Clay lubricant Otobi membantu proses lubrikasi saat anda dalam proses clay bar, sehingga proses menjadi lebih mudah dan efisien.\n\nKEGUNAAN: \n- Membantu proses lubrikasi untuk proses clay bar.	55000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777105637369-vjyu32x.jpg	Perawatan Kendaraan	0	2026-04-25 08:27:21.474	2026-04-25 08:27:31.245
prod_1777101151016	OTOBI PH Balanced Car Shampoo 550ml	PH Balanced Car Shampoo Snow Foam Coating Safe Wax Mobil Motor.\n\nCar Shampoo - PH Balanced - Tidak Mengikis Coating / Wax / Sealant.	55000.00	550	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777101146775-pt96x32.jpg	["Car Wash","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-25 07:12:31.016	2026-04-29 09:18:27.63
prod_1777100758023	OTOBI Interior Cleaner UV Protect 250ml	Pembersih interior kendaraan yang ampuh untuk noda yang ada di interior. Produk ini dapat digunakan untuk membersihkan kotoran ringan, sedang, bahkan berat. Untuk kotoran berat, harap gunakan bantuan sikat (sikat gigi atau sikat yang agak kaku). Cara pakai tinggal semprot, gosok dengan lap atau sikat sampai kotoran bersih, pastikan semua kotoran terangkat.\n\nUntuk noda bandel, atau kotoran yang sudah sangat lama menempel, gunakan APC (lebih keras, namun tetap aman untuk interior).	55000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777100753981-ophx9bn.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-25 07:05:58.023	2026-04-29 09:15:40.588
prod_1777101275410	OTOBI Tar & Bug Remover 250ml	Tar & Bug Remover Penghilang Noda Aspal Solar Getah Serangga Kotoran.	60000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777101270910-05mlk94.jpg	["Perawatan Kendaraan","Perawatan Body"]	0	2026-04-25 07:14:35.411	2026-04-29 09:19:03.845
prod_1777103554556	OTOBI Ultimate Wash & Wax Shampoo PH Balanced 500ml	KEGUNAAN:\n\n- Menambah kilau\n\n- Sangat optimal untuk membersihkan kendaraan (mobil atau motor)\n\n- Dapat digunakan sebagai car shampoo biasa, atau snow foam\n\n- Aman untuk digunakan pada kendaraan yang telah di treatment dengan ceramic coating, wax, atau sealant\n\n- Tidak mengikis coating	60000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777103531624-30b8b58.jpg	["Car Wash","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-25 07:52:34.581	2026-04-29 09:20:01.32
prod_1777105838836	OTOBI Endurance Trim Dressing 250ml	Pengkilap bagian plastik dan karet pada eksterior kendaraan, daya tahan lama, tidak mengandung silicon.	70000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777105833175-qmltn3t.jpg	["Perawatan Kendaraan","Restorasi Perawatan Trim"]	0	2026-04-25 08:30:38.845	2026-04-29 09:23:53.117
prod_1777112947748	OTOBI Hybrid Ceramic Wax + Sealant 	Paket perawatan + pengkilap body mobil - Si02 based product - semi ceramic. \n\n\n\nCara pakai:\n\nGunakan Hybrid Ceramic Wax (botol kecil) setiap 2-3 bulan. Cara pakai: tuang sedikit (2-4 tetes) ke sponge applicator pad kuning, ratakan. Tunggu 5 menit, lap bersih. \n\n\n\nGunakan Hybrid Ceramic Sealant (botol semprot besar) setiap kali cuci kendaraan.Cara pakai: semprot dan lap. \n\nKelebihan Si02:\n\n- Daya tahan tinggi\n\n- Meninggalkan lapisan yang lebih tahan dibanding wax tradisional\n\n- High filler - menyamarkan baret halus\n\n- Ultra hydrophobic - sangat anti air - hydrophobic sangat baik	125000.00	350	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777112940512-jew63ok.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-25 10:29:07.749	2026-04-29 09:27:28.7
prod_1777113115046	OTOBI Interior Dressing 250ml	INTERIOR DRESSING (NATURAL SHINE).\n\n\n\nPengkilap Interior / Dashboard Kendaraan.\n\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan seluruh bagian interior kendaraan.\n\n- Mengkilapkan dan melindungi dashboard, bagian trim, plastik, dan karet interior kendaraan.\n\n- Aman digunakan pada bagian plastik, kain, kulit, dan karet.\n\n\nCARA PENGGUNAAN INTERIOR DRESSING:\n\n1. Cukup semprot dressing ke lap.\n\n2. Aplikasikan dressing ke panel.\n\n3. Ulangi sampai memperoleh hasil maksimal.	60000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777113108787-z0j5lrj.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-25 10:31:55.046	2026-04-29 09:28:17.041
prod_1777113759788	OTOBI Sealant Guard 250ml	Sealant Guard / Wax Semi Coating Mobil Motor Pengkilap Cat Helm Otobi.\n\nSEALANT GUARD TERBAIK!\n\nVIDEO WAJIB DITONTON DAN BUKTIKAN SENDIRI!\n\nPengkilap Exterior Kendaraan.\n\n(bisa untuk puluhan pemakaian).\n\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan cat kendaraan (mobil atau motor), dan melindungi cat dari UV.\n\n- Mengembalikan kepekatan cat di mobil dan motor dalam sekejap.\n\n- Aman untuk digunakan atau jika terkena di segala permukaan (cat, plastik, kaca, dll).\n\n- Efek daun talas yang luar biasa, sehingga kotoran mudah jatuh.\n\n- Tahan hingga 2 bulan (asal tidak dicuci sembarangan).	49999.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777113754452-8hx5xgd.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-25 10:42:39.797	2026-04-29 10:13:38.1
prod_1777278258776	OTOBI Car Air Freshener Wild Berry 70ml	Parfum Mobil Aroma Wild Berry.\n\nWild Berry: Aroma campuran berry segar Amerika, parfum yang baunya sangat segar dan tidak terlalu tajam. Karakter aroma buah-buahan, sedikit manis, tapi tidak menusuk di hidung.\n\nIsi 70ml, bisa untuk ratusan kali semprot. \n\nANJURAN PEMAKAIAN:\n\nSemprot 2-3 kali di bagian karpet, sehingga parfum stay di 1 area. Jika disemprot ke udara, parfum tidak akan tahan lama, karena parfum berbahan dasar alkohol, dan akan menguap.	20000.00	70	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777278252164-b39uu6x.jpg	Parfum Mobil	0	2026-04-27 08:24:18.785	2026-04-27 08:24:18.785
prod_1777278385223	OTOBI Car Air Freshener Caffe Latte 70ml	Parfum Mobil Aroma Caffe Latte.\n\nCaffe Latte: Parfum aroma kopi segar, cocok untuk menghilangkan bau tidak sedap di dalam kendaraan.\n\nIsi 70ml, bisa untuk ratusan kali semprot. \n\nANJURAN PEMAKAIAN:\n\nSemprot 2-3 kali di bagian karpet, sehingga parfum stay di 1 area. Jika disemprot ke udara, parfum tidak akan tahan lama, karena parfum berbahan dasar alkohol, dan akan menguap.	20000.00	70	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777278380121-owziesb.jpg	Parfum Mobil	0	2026-04-27 08:26:25.224	2026-04-27 08:26:25.224
prod_1777278549445	OTOBI Tire Dressing Semir Ban 250ml	Otobi Semir Ban Tire Dressing - Non Silicon - Tahan Lama.\n\n\n\nSemir Ban / Tire Dressing.\n\n\n\nSETIAP PEMBELIAN TERMASUK:\n\n1 Otobi Tire Dressing\n\nBONUS 1 Sponge Pad Aplikator\n\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan ban kendaraan anda dengan aman, daya tahan lama.\n\n\n\nCARA PENGGUNAAN:\n\n1. Aplikasikan cairan pada ban yang ingin dikilapkan\n\n2. Ban sebaiknya dalam keadaan sangat bersih\n\n3. Jika ada cairan berlebih, diamkan sebentar, lalu lap dengan lap bersih perlahan - lahan\n\n4. Ulangi proses sampai memperoleh hasil yang maksimal	70000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777278545014-6z77f10.jpg	Perawatan Ban dan Velg	0	2026-04-27 08:29:09.453	2026-04-27 08:29:09.453
prod_1777105982379	OTOBI Engine Undercarriage Dressing 250ml	ENGINE & UNDERCARRIAGE DRESSING.\n\nPengkilap mesin dan kolong kendaraan (natural look, tidak terlalu berminyak).\n\nKEGUNAAN:\n\n- Merawat dan memberikan efek kilap pada mesin dan undercarriage (kolong) kendaraan.\n\n- Aman digunakan pada bagian plastik dan karet.	55000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777105974833-ki1sx9u.jpg	["Perawatan Kendaraan","Perawatan Mesin"]	0	2026-04-25 08:33:02.381	2026-04-29 09:24:36.818
prod_1777112697005	OTOBI Graphene Sealant Spray Wax 250ml	Graphene Sealant Spray - OUR BEST SPRAY SEALANT YET!\n\n\n\nFungsi: pengkilap body mobil, motor (cat kendaraan). Bisa di aplikasikan di hampir semua permukaan: asalkan permukaan nya glossy / ada clear coat nya. Aman untuk di aplikasikan di atas ceramic coating.\n\n\n\nKeunggulan:\n\n\n\n1. Zero smear technology - tanpa harus ribet lap terlalu susah, sealant ini tinggal di lap, ratakan dengan mudah, dan hasil akan merata dengan sangat cepat. Gloss akan langsung terlihat dalam hitungan detik\n\n\n\n2. Menyamarkan baret halus - swirl halus tersamar dengan mudah\n\n\n\n3. High gloss, adds depth - warna hitam akan menjadi semakin hitam pekat, warna merah, kuning, biru, dan lainnya akan jadi lebih menyala. Warna terang akan jadi sangat glossy. Bahasa umum nya: KINCLONG\n\n\n\n4. Graphene means DURABILITY\n\n\n\n5. Efek daun talas bak ceramic coating, aplikasi semudah spray wax	60000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777112691647-aq9ykcz.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-25 10:24:57.014	2026-04-29 09:25:46.914
prod_1777113512080	OTOBI Matte Protection 250ml	Di formulasikan khusus untuk cat doff / matte. Dapat digunakan di permukaan yang matte seperti trim, cat matte, sticker matte, vinyl wrap matte. Bahan di formulasikan khusus, dan aman untuk dipakai dengan jangka waktu panjang. Tidak akan merusak cat jika digunakan jangka panjang (oil based).\n\nKeunggulan:\n\n1. Proteksi, efek daun talas pada cat, sticker / wrap dan trim matte.\n\n2. Memberikan depth / kepekatan pada warna matte kendaraan (warna lebih menyala).\n\n3. Tidak memberikan kilap yang berlebih.\n\n4. Efek soft coating yang tahan cukup lama.\n\n5. Pemakaian yang sangat mudah.	65000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777113507496-dj5poye.jpg	["Perawatan Kendaraan","Perawatan Body","Coating Kendaraan"]	0	2026-04-25 10:38:32.089	2026-04-29 09:29:31.493
prod_1777278613810	OTOBI Tire Dressing Semir Ban 500ml	Otobi Semir Ban Tire Dressing - Non Silicon - Tahan Lama.\n\n\n\nSemir Ban / Tire Dressing.\n\n\n\nSETIAP PEMBELIAN TERMASUK:\n\n1 Otobi Tire Dressing\n\nBONUS 1 Sponge Pad Aplikator\n\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan ban kendaraan anda dengan aman, daya tahan lama.\n\n\n\nCARA PENGGUNAAN:\n\n1. Aplikasikan cairan pada ban yang ingin dikilapkan\n\n2. Ban sebaiknya dalam keadaan sangat bersih\n\n3. Jika ada cairan berlebih, diamkan sebentar, lalu lap dengan lap bersih perlahan - lahan\n\n4. Ulangi proses sampai memperoleh hasil yang maksimal	125000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777278609133-zn7epqn.jpg	Perawatan Ban dan Velg	0	2026-04-27 08:30:13.826	2026-04-27 08:30:13.826
prod_1777279561657	OTOBI Interior Cleaner UV Protect 500ml	Pembersih interior kendaraan yang ampuh untuk noda yang ada di interior. Produk ini dapat digunakan untuk membersihkan kotoran ringan, sedang, bahkan berat. Untuk kotoran berat, harap gunakan bantuan sikat (sikat gigi atau sikat yang agak kaku). Cara pakai tinggal semprot, gosok dengan lap atau sikat sampai kotoran bersih, pastikan semua kotoran terangkat.\n\nUntuk noda bandel, atau kotoran yang sudah sangat lama menempel, gunakan APC (lebih keras, namun tetap aman untuk interior).	95000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777279557740-doem9a0.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-27 08:46:01.659	2026-04-29 10:23:07.416
prod_1777280261385	OTOBI Water Spot Remover 500ml	Pembersih jamur dan kerak pada cat body kendaraan. \n\n\nSETIAP PEMBELIAN TERMASUK:\n\n1 Otobi Water Spot Remover.\n\nBONUS 1 Pasang Sarung Tangan Latex Disposable.\n\nKardus packing & bubble wrap.\n\nKEGUNAAN:\n\n- Sangat optimal untuk menghilangkan jamur dan kerak pada bodi dan kaca SAMPING MOBIL JEPANG.\n\n- Tidak mengikis atau menimbulkan baret.	115000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777280256300-9jf1uyc.jpg	["Perawatan Kendaraan","Perawatan Ban dan Velg","Perawatan Body"]	0	2026-04-27 08:57:41.394	2026-04-29 10:25:12.926
prod_1777280473635	OTOBI Brazilian Carnauba Wax Spray 500ml	Deskripsi Brazilian Carnauba Wax Spray - Liquid Paint Protection Cair Otobi.\n\nCarnauba Wax Terbaik! Car waxing made easy!\n\nPengkilap Exterior Kendaraan, nge wax kendaraan jadi gampang banget!\n\n(bisa untuk puluhan pemakaian).\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan cat kendaraan (mobil atau motor), dan melindungi cat dari UV.\n\n- Mengembalikan kepekatan cat di mobil dan motor dalam sekejap.\n\n- Aman untuk digunakan untuk cat.\n\n- Efek daun talas yang luar biasa, sehingga kotoran mudah jatuh.\n\n- Tahan hingga 2 bulan (asal tidak dicuci sembarangan).	110000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777280469003-pl91s1f.jpg	["Coating Kendaraan","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-27 09:01:13.636	2026-04-29 10:25:42.771
prod_1777278870211	OTOBI APC All Purpose Cleaner Pembersih Interior 500ml	Pembersih kotoran pada bagian interior atau exterior kendaraan.\n\nContoh: plafon, jok kulit, jok kain / fabric, karpet, sabuk pengaman, dashboard, dan lain-nya. \n\nBedanya dengan Otobi Interior Cleaner: APC lebih keras, lebih cocok untuk noda bandel. Tetap aman untuk semua permukaan di dalam interior kendaraan. \n\nPemakaian tinggal di semprot, gosok, dan lap / sikat. \n\nKEGUNAAN:\n\n- Sangat optimal untuk membersihkan kotoran dan noda di jok, karpet, dan lainnya\n\n- Aman digunakan pada bagian panel plastik, jok kulit, jok fabric, plafon, dan lain-nya.	100000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777278866193-mfbzd77.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-27 08:34:30.213	2026-04-29 10:21:53.297
prod_1777279199517	OTOBI Engine Degreaser 500ml	Pembersih kotoran pada bagian mesin kendaraan.\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk membersihkan kotoran, grease, kerak, oli pada bagian mesin.\n\n- Aman digunakan pada bagian plastik, chrome, metal, selang, besi, dan karet.	95000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777279194774-z7ifngs.jpg	["Perawatan Mesin","Perawatan Kendaraan"]	0	2026-04-27 08:39:59.521	2026-04-29 10:22:35.125
prod_1777279699169	OTOBI IPA Paint Degreaser Pre Wax Cleaner 500ml	Pre-coat membersihkan sisa wax atau minyak polesan dari compound (kompon) dan polish. Cocok untuk digunakan sebelum proses aplikasi nano coating, wax, atau sealant. Produk ini akan membuat coating, wax, dan sealant anda menjadi lebih merekat dan tahan lama.\n\nKEGUNAAN:\n\n- Sangat optimal untuk membersihkan sisa-sisa wax dan minyak pada mobil sebelum proses wax dan nano ceramic coating (paint degreaser).\n\n- Tidak mengandung silikon.\n\n- Aman digunakan pada cat kendaraan.	105000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777279694503-hsddidb.jpg	["Coating Kendaraan","Kebutuhan Poles"]	0	2026-04-27 08:48:19.175	2026-04-29 10:23:41.24
prod_1777279869327	OTOBI PH Balanced Car Shampoo 1L	PH Balanced Car Shampoo Snow Foam Coating Safe Wax Mobil Motor.\n\nCar Shampoo - PH Balanced - Tidak Mengikis Coating / Wax / Sealant.\n\nNetto:  (bisa untuk puluhan pemakaian).\n\nKEGUNAAN:\n\n- Sangat optimal untuk membersihkan kendaraan (mobil atau motor).\n\n- Dapat digunakan sebagai car shampoo biasa, atau snow foam.\n\n- Aman untuk digunakan pada kendaraan yang telah di treatment dengan ceramic coating, wax, atau sealant.\n\n- Tidak mengikis coating.	95000.00	1000	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777279865210-58u8lqi.jpg	["Car Wash","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-27 08:51:09.368	2026-04-29 10:24:13.408
prod_1777280045100	OTOBI Tar & Bug Remover 500ml	Tar & Bug Remover Penghilang Noda Aspal Solar Getah Serangga Kotoran.\n\n(bisa untuk puluhan pemakaian).\n\nKEGUNAAN:\n\n- Sangat optimal untuk membersihkan cat kendaraan (mobil atau motor), yang terkena noda dari aspal, membersihkan lem bekas stiker, dll.\n\n- Membersihkan kotoran dalam sekejap.\n\n- Aman untuk digunakan atau jika terkena di segala permukaan (cat, plastik, kaca, dll).	110000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777280041795-vo4ghu8.jpg	["Perawatan Kendaraan","Perawatan Body"]	0	2026-04-27 08:54:05.102	2026-04-29 10:24:49.19
prod_1777279410828	OTOBI Heavy Duty Degreaser 500ml	HEAVY DUTY DEGREASER & WHEEL CLEANER.\n\nPembersih maksimal untuk noda oli dan kotoran membandel pada eksterior kendaraan. Cocok untuk digunakan sebagai pembersih ruang mesin, kaki-kaki, velg, dan undercarriage (kolong) mobil.\n\nKEGUNAAN:\n\n- Sangat optimal digunakan pada bagian eksterior kendaraan.\n\n- Membersihkan noda membandel pada exterior kendaraan.\n\n- Membersihkan kotoran, grease, oli pada eksterior mobil bagian mesin, undercarriage (kolong) dan sela-sela kendaraan.\n\n- Aman digunakan pada bagian plastik, chrome, metal, selang, dan karet.	100000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777279390590-9nyy0rl.jpg	["Perawatan Mesin","Perawatan Kendaraan","Perawatan Ban dan Velg"]	0	2026-04-27 08:43:30.837	2026-04-29 10:42:37.919
prod_1777280589853	OTOBI Clay Lubricant 500ml	Clay lubricant Otobi membantu proses lubrikasi saat anda dalam proses clay bar, sehingga proses menjadi lebih mudah dan efisien.\n\nKEGUNAAN:\n\n- Membantu proses lubrikasi untuk proses clay bar.\n\n\nCARA PENGGUNAAN:\n\n1. Semprot Otobi clay lubricant.\n\n2. Gosok clay.\n\n3. Jika kurang, atau clay mulai menempel, ulangi proses.	100000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777280585623-dn4zubn.jpg	Perawatan Kendaraan	0	2026-04-27 09:03:09.862	2026-04-27 09:03:34.869
prod_1777280862598	OTOBI Engine Undercarriage Dressing 500ml	ENGINE & UNDERCARRIAGE DRESSING.\n\nPengkilap mesin dan kolong kendaraan (natural look, tidak terlalu berminyak).\n\n\nKEGUNAAN:\n\n- Merawat dan memberikan efek kilap pada mesin dan undercarriage (kolong) kendaraan.\n\n- Aman digunakan pada bagian plastik dan karet.\n\n\n\nCARA PENGGUNAAN:\n\n1. BERSIHKAN dahulu bagian yang ingin dikilapkan.\n\n2. Kocok, lalu semprotkan Otobi Engine & Undercarriage Dressing secukupnya.\n\n3. Ratakan dengan menggunakan kuas atau busa poles.\n\n4. Jika ada cairan berlebih, biarkan sampai mengering.	105000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777280859308-2a0qgoc.jpg	["Perawatan Kendaraan","Perawatan Mesin"]	0	2026-04-27 09:07:42.599	2026-04-29 10:27:32.086
prod_1777281019115	OTOBI Graphene Sealant Spray Wax 500ml	Graphene Sealant Spray - OUR BEST SPRAY SEALANT YET!\n\nFungsi: pengkilap body mobil, motor (cat kendaraan). Bisa di aplikasikan di hampir semua permukaan: asalkan permukaan nya glossy / ada clear coat nya. Aman untuk di aplikasikan di atas ceramic coating.\n\nKeunggulan:\n\n1. Zero smear technology - tanpa harus ribet lap terlalu susah, sealant ini tinggal di lap, ratakan dengan mudah, dan hasil akan merata dengan sangat cepat. Gloss akan langsung terlihat dalam hitungan detik.\n\n2. Menyamarkan baret halus - swirl halus tersamar dengan mudah.\n\n3. High gloss, adds depth - warna hitam akan menjadi semakin hitam pekat, warna merah, kuning, biru, dan lainnya akan jadi lebih menyala. Warna terang akan jadi sangat glossy. Bahasa umum nya: KINCLONG.\n\n4. Graphene means DURABILITY.\n\n5. Efek daun talas bak ceramic coating, aplikasi semudah spray wax.	110000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777281015262-lbv6jxf.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-27 09:10:19.117	2026-04-29 10:28:06.968
prod_1777281210561	OTOBI Interior Dressing 500ml	INTERIOR DRESSING (NATURAL SHINE).\n\nPengkilap Interior / Dashboard Kendaraan.\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan seluruh bagian interior kendaraan.\n\n- Mengkilapkan dan melindungi dashboard, bagian trim, plastik, dan karet interior kendaraan.\n\n- Aman digunakan pada bagian plastik, kain, kulit, dan karet.	110000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777281206191-0vk2ukr.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-27 09:13:30.569	2026-04-29 10:28:52.97
prod_1777113244106	OTOBI Leather Cleaner & Conditioner 250ml	Upgraded formula: mengandung lebih banyak natural vitamin yang di rancang khusus untuk leather. Melembabkan leather (leather akan terasa lebih soft) setelah produk mengering dengan sempurna. Kini dengan aroma yang lebih natural (new car leather smell). \n\n\n\n**Produk ini tidak untuk digunakan pada bahan suede.\n\n\n\nKEGUNAAN:\n\n1. Optimal untuk membersihkan noda ringan pada jok kulit dan sintesis.\n\n2. Menyegarkan warna jok kulit / sintesis.\n\n3. Melembabkan jok kulit agar tidak kering (mencegah jok kulit menjadi retak dan pecah).\n\n\n\nProduk ini tidak terlalu berminyak seperti leather conditioner lain. Aroma "new leather scent" yang wangi nya bisa dibilang seperti "leather bersih dan baru", yang tidak menusuk hidung.	110000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777113228968-pzzuxh6.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-25 10:34:04.106	2026-04-29 09:28:34.731
prod_1777280741015	OTOBI Endurance Trim Dressing 500ml	Pengkilap bagian plastik dan karet pada eksterior kendaraan, daya tahan lama, tidak mengandung silicon.\n\n\nSETIAP PEMBELIAN TERMASUK:\n\n1 Otobi Endurance Trim Dressing.\n\nBONUS 1 busa sponge applicator pad.\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan bagian eksterior kendaraan yang berbahan plastik dan karet.\n\n- Memberikan proteksi maksimal terhadap sinar UV (mencegah keretakan).\n\n- Aman digunakan pada bagian plastik, karet, dan vinyl.\n\n- TAHAN LAMA - hingga 2 bulan bila dicuci dengan sabun yang benar dan tidak mengikis (sabun mengikis adalah sabun yang PH nya rendah, seperti Sunlight atau Rinso - harap menggunakan shampoo khusus mobil).	125000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777280737374-6i8zp2d.jpg	["Perawatan Kendaraan","Restorasi Perawatan Trim"]	0	2026-04-27 09:05:41.019	2026-04-29 10:26:24.562
prod_1777281420234	OTOBI Leather Cleaner & Conditioner 100ml	Otobi Leather Cleaner & Conditioner.\n\nUpgraded formula: mengandung lebih banyak natural vitamin yang di rancang khusus untuk leather. Melembabkan leather (leather akan terasa lebih soft) setelah produk mengering dengan sempurna. Kini dengan aroma yang lebih natural (new car leather smell). \n\n**Produk ini tidak untuk digunakan pada bahan suede.\n\nKEGUNAAN:\n\n1. Optimal untuk membersihkan noda ringan pada jok kulit dan sintesis.\n\n2. Menyegarkan warna jok kulit / sintesis.\n\n3. Melembabkan jok kulit agar tidak kering (mencegah jok kulit menjadi retak dan pecah).\n\nProduk ini tidak terlalu berminyak seperti leather conditioner lain. Aroma "new leather scent" yang wangi nya bisa dibilang seperti "leather bersih dan baru", yang tidak menusuk hidung.	60000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777281417577-3dwqfne.jpg	["Perawatan Interior","Perawatan Kendaraan"]	0	2026-04-27 09:17:00.242	2026-04-29 10:29:01.356
prod_1777281761532	OTOBI Matte Protection 500ml	Di formulasikan khusus untuk cat doff / matte. Dapat digunakan di permukaan yang matte seperti trim, cat matte, sticker matte, vinyl wrap matte. Bahan di formulasikan khusus, dan aman untuk dipakai dengan jangka waktu panjang. Tidak akan merusak cat jika digunakan jangka panjang (oil based).\n\nKeunggulan:\n\n1. Proteksi, efek daun talas pada cat, sticker / wrap dan trim matte.\n\n2. Memberikan depth / kepekatan pada warna matte kendaraan (warna lebih menyala).\n\n3. Tidak memberikan kilap yang berlebih.\n\n4. Efek soft coating yang tahan cukup lama.\n\n5. Pemakaian yang sangat mudah.	120000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777281757559-trnpz89.jpg	["Perawatan Kendaraan","Perawatan Body","Coating Kendaraan"]	0	2026-04-27 09:22:41.534	2026-04-29 10:30:51.709
prod_1777282273835	OTOBI Top Coat 500ml	Otobi Top Coat - Ceramic Coating Spray Care (untuk perawatan kendaraan yang sudah di ceramic coating).\n\nKegunaan:\n\nUntuk merawat, dan menambah umur ceramic coating. Boosting hydrophobic effect (efek daun talas) di setiap pemakaian. Pemakaian dapat dilakukan 1 bulan sekali. Coating akan lebih awet, warna dan kilap akan terjaga.\n\nSARAN KAMI:\n\nCeramic coating juga dapat dirawat dengan sabun PH Netral / Balance, teknik cuci mobil yang baik dan tidak menggores, lap dengan microfiber berkualitas, agar coating tidak terkikis. Mobil yang sudah di coating tidak akan menjadi otomatis anti gores / baret dan jamur. Ceramic coating harus terus dirawat dengan TEKNIK cuci yang baik dan perawatan kendaraan yang benar, agar awet dan terus terjaga.\n\nCARA PENGGUNAAN:\n\n1. Semprotkan Otobi Top Coat pada bagian yang ingin di-proteksi.\n\n2. Ratakan menggunakan lap.\n\n3. Buff secara merata dengan bagian lap yang kering.\n\n4. Ulangi proses sampai memperoleh hasil maksimal.	115000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777282269320-fwpgt67.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-27 09:31:13.86	2026-04-29 10:33:40.659
prod_1777282749709	OTOBI Rat Repellent 250ml	Cairan pengusir tikus (BUKAN RACUN), aman, 100% organik dan alami, tidak mengandung zat berbahaya.\n\nCairan ini memiliki aroma yang sangat tidak disukai tikus, sehingga tikus cenderung untuk pergi saat mencium aroma dari cairan ini. Bisa digunakan untuk daerah yang biasa di diami / di datangi oleh tikus. Contoh nya: kap mesin mobil (biasanya kabel-kabel digigit tikus), sekitar tong sampah yang banyak makanan tikus, dan area lainnya.\n\nCara pakai:\n\nKadang cairan ini membutuhkan beberapa hari untuk bekerja, karena kita harus menyemprotkan nya selama kurang lebih 7 hari. Selama 7 hari, setelah cairan ini disemprotkan secara rutin, hari demi hari, tikus akan semakin tidak suka dengan aroma dari cairan ini, dan lama-kelamaan, tikus akan pergi dengan sendiri nya. Tikus juga cenderung untuk menjadi kapok dan tidak mau kembali ke area yang sama.\n\n1. Semprotkan Otobi Rat Be Gone ke bagian / area yang biasa di datangi tikus.\n\n2. Pastikan untuk semprot merata.\n\n3. Lakukan pemyemprotan selama 7 hari berturut-turut, dan lihat perkembangan nya.\n\n4. Tikus akan pergi, dan penyemprotan bisa dilakukan sekitar 6 bulan setelah nya.	45000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777282740746-ps5vsg8.jpg	Pengusir Tikus	0	2026-04-27 09:39:09.711	2026-04-27 09:39:09.711
prod_1777281935491	OTOBI Sealant Guard 500ml	Sealant Guard / Wax Semi Coating Mobil Motor Pengkilap Cat Helm Otobi.\n\nSEALANT GUARD TERBAIK!\n\nVIDEO WAJIB DITONTON DAN BUKTIKAN SENDIRI!\n\nPengkilap Exterior Kendaraan.\n\n(bisa untuk puluhan pemakaian).\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan cat kendaraan (mobil atau motor), dan melindungi cat dari UV.\n\n- Mengembalikan kepekatan cat di mobil dan motor dalam sekejap.\n\n- Aman untuk digunakan atau jika terkena di segala permukaan (cat, plastik, kaca, dll).\n\n- Efek daun talas yang luar biasa, sehingga kotoran mudah jatuh.\n\n- Tahan hingga 2 bulan (asal tidak dicuci sembarangan).	95000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777281932158-745etem.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-27 09:25:35.492	2026-04-29 10:31:13.714
prod_1777282453421	OTOBI Trim Dressing 250ml	Pengkilap bagian plastik dan karet pada eksterior kendaraan.\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan bagian eksterior kendaraan yang berbahan plastik dan karet.\n\n- Memberikan proteksi maksimal terhadap sinar UV (mencegah keretakan).\n\n- Aman digunakan pada bagian plastik, karet, dan vinyl.\n\n\nCARA PENGGUNAAN:\n\n1. Bersihkan dahulu bagian yang ingin dikilapkan.\n\n2. Semprotkan Otobi Trim Dressing secukupnya.\n\n3. Ratakan dengan menggunakan kuas atau busa poles.\n\n4. Jika ada cairan berlebih, lap dengan menggunakan lap atau microfiber.	70000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777282447969-v5e5w6f.jpg	["Perawatan Kendaraan","Restorasi Perawatan Trim"]	0	2026-04-27 09:34:13.424	2026-04-29 10:34:01.278
prod_1777282507311	OTOBI Trim Dressing 500ml	Pengkilap bagian plastik dan karet pada eksterior kendaraan.\n\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengkilapkan bagian eksterior kendaraan yang berbahan plastik dan karet.\n\n- Memberikan proteksi maksimal terhadap sinar UV (mencegah keretakan).\n\n- Aman digunakan pada bagian plastik, karet, dan vinyl.\n\n\nCARA PENGGUNAAN:\n\n1. Bersihkan dahulu bagian yang ingin dikilapkan.\n\n2. Semprotkan Otobi Trim Dressing secukupnya.\n\n3. Ratakan dengan menggunakan kuas atau busa poles.\n\n4. Jika ada cairan berlebih, lap dengan menggunakan lap atau microfiber.	130000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777282502891-s9xt8a8.jpg	["Perawatan Kendaraan","Restorasi Perawatan Trim"]	0	2026-04-27 09:35:07.314	2026-04-29 10:34:14.302
prod_1777282824177	OTOBI Rat Repellent 500ml	Cairan pengusir tikus (BUKAN RACUN), aman, 100% organik dan alami, tidak mengandung zat berbahaya.\n\nCairan ini memiliki aroma yang sangat tidak disukai tikus, sehingga tikus cenderung untuk pergi saat mencium aroma dari cairan ini. Bisa digunakan untuk daerah yang biasa di diami / di datangi oleh tikus. Contoh nya: kap mesin mobil (biasanya kabel-kabel digigit tikus), sekitar tong sampah yang banyak makanan tikus, dan area lainnya.\n\nCara pakai:\n\nKadang cairan ini membutuhkan beberapa hari untuk bekerja, karena kita harus menyemprotkan nya selama kurang lebih 7 hari. Selama 7 hari, setelah cairan ini disemprotkan secara rutin, hari demi hari, tikus akan semakin tidak suka dengan aroma dari cairan ini, dan lama-kelamaan, tikus akan pergi dengan sendiri nya. Tikus juga cenderung untuk menjadi kapok dan tidak mau kembali ke area yang sama.\n\n1. Semprotkan Otobi Rat Be Gone ke bagian / area yang biasa di datangi tikus.\n\n2. Pastikan untuk semprot merata.\n\n3. Lakukan pemyemprotan selama 7 hari berturut-turut, dan lihat perkembangan nya.\n\n4. Tikus akan pergi, dan penyemprotan bisa dilakukan sekitar 6 bulan setelah nya.	85000.00	500	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777282814940-gquksi5.jpg	Pengusir Tikus	0	2026-04-27 09:40:24.181	2026-04-27 09:40:24.181
prod_1777283320675	OTOBI Glass Guard 100ml	Netto: 100ml (bisa untuk 10-15 kali pemakaian).\n\nKEGUNAAN:\n\nKaca menjadi sangat licin, sehingga wiper tidak menyeret, dan air akan turun / naik secara otomatis (efek daun talas atau hydrophobic). Tidak perlu menggunakan wiper saat berkendara di kecepatan tinggi.\n\nCARA PENGGUNAAN:\n\n1. Semprot sedikit glass guard ke microfiber yang telah dilipat menjadi 4 sisi.\n\n2. Usapkan ke kaca sampai semua bagian terkena merata.\n\n3. Tunggu 30 detik setelah aplikasi.\n\n3. Lap dengan bagian belakang lap sampai bersih.\n\n4. TUNGGU 2 JAM SETELAH APLIKASI SEBELUM KACA TERKENA AIR.	50000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777283314226-tukuhs5.jpg	["Perawatan Kaca","Coating Kendaraan"]	0	2026-04-27 09:48:40.681	2026-04-29 10:35:09.968
prod_1777348776046	OTOBI Bike Wash 250ml	Otobi Bike Wash - Pembersih Sepeda - All Purpose Bicycle Cleaner.\n\nTerbuat dari bahan dasar yang sangat aman untuk sepeda. TIDAK MENGANDUNG unsur kimia yang berbahaya seperti: ammonia, acid atau HF (air keras) yang dapat merusak lapisan sepeda anda.\n\nCara pakai sangat mudah: semprot ke bagian yang kotor, dan seka dengan lap microfiber.\n\nUsahakan untuk tidak mencuci sepeda dengan air, karena air yang dibiarkan mengering akan menimbulkan mineral deposit dan karat.\n\nBike Wash dirancang KHUSUS untuk permukaan sepeda, aman untuk SEMUA merk dan jenis sepeda. Aman untuk digunakan di cat glossy, matte, karet, ban, velg dan SEMUA permukaan.\n\nSebaiknya gunakan Otobi Bike Shine sehabis dibersihkan, agar permukaan sepeda selalu terlindungi dan tidak kusam.	50000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777348771661-qy2pwxb.jpg	Perawatan Sepeda	0	2026-04-28 03:59:36.054	2026-04-28 03:59:43.083
prod_1777285614605	OTOBI Premium Polish 100ml	Spesifikasi :\n\n- Premium Polish (Step 2 untuk Paint Correction, digunakan setelah compound).\n\n- Bisa digunakan dengan busa poles tipe polishing (medium soft).\n\n- Bisa untuk poles tangan atau mesin.	60000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777285610490-kvndesf.jpg	["Perawatan Kendaraan","Kebutuhan Poles","Perawatan Body"]	0	2026-04-27 10:26:54.606	2026-04-29 10:37:16.338
prod_1777285206580	OTOBI Correction Compound 100ml	Bonus 1 Pad Aplikator.\n\nSpesifikasi :\n\n- Correction Compound (Step 1 untuk Paint Correction).\n\n- Bisa digunakan dengan busa poles tipe cutting.\n\n- Bisa untuk poles tangan.	60000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777285202195-o7jszhy.jpg	["Perawatan Kendaraan","Kebutuhan Poles","Perawatan Body"]	0	2026-04-27 10:20:06.583	2026-04-29 10:35:59.715
prod_1777285442941	OTOBI Hyper Dressing 100ml	Hyper Dressing - dressing / pengkilap untuk perawatan trim plastik dan ban, dengan formula water based. Kilap yang warm, khas water based, yang tidak lengket dan mudah untuk dibersihkan.\n\nNetto: 100ML\n\nGRATIS 1 Pad Aplikator\n\nHigh gloss - high shine.\n\nAman digunakan untuk semua jenis karet, plastik, trim, dan lainnya. Bisa digunakan untuk perawatan mingguan atau bulanan untuk mencegah trim kusam karena matahari dan iklim tropis.\n\nCara penggunaan:\n\n1. Tuang Hyper Dressing secukup nya ke pad yang sudah disediakan (a little goes a long way - sedikit sudah cukup untuk ditarik panjang).\n\n2. Ratakan ke bagian trim yang ingin di proteksi.	35000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777285437029-hmf3y9a.jpg	["Perawatan Ban dan Velg","Restorasi Perawatan Trim"]	0	2026-04-27 10:24:02.949	2026-04-29 10:37:00.773
prod_1777348889196	OTOBI Bike Shine 250ml	Otobi Bike Shine - Pengkilap Sepeda - All Surface Bicycle Gloss Enhancer.\n\nTerbuat dari bahan dasar yang sangat aman untuk sepeda. TIDAK MENGANDUNG unsur kimia yang berbahaya yang dapat merusak lapisan sepeda anda. Terbuat dari bahan dasar sealant polymer berkualitas.\n\nCara pakai sangat mudah: semprot ke bagian yang ingin diproteksi, dan seka sampai kilap / bersih dengan lap microfiber.\n\nUsahakan untuk tidak mencuci sepeda dengan air, karena air yang dibiarkan mengering akan menimbulkan mineral deposit dan karat.\n\nBike Shine dirancang KHUSUS untuk permukaan sepeda, aman untuk SEMUA merk dan jenis sepeda. Aman untuk digunakan di cat glossy, matte, karet, ban, velg dan SEMUA permukaan.\n\nSebaiknya gunakan Otobi Bike Shine sehabis debu dibersihkan, agar permukaan sepeda selalu terlindungi dan tidak kusam.	50000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777348885673-5qbx3vc.jpg	Perawatan Sepeda	0	2026-04-28 04:01:29.197	2026-04-28 04:02:03.383
prod_1777349082312	OTOBI Bike Chain Lubricant 100ml	Otobi Bicycle Chain Lube - Pelumas Rantai Sepeda.\n\nTerbuat dari bahan dasar yang berkualitas, aman, dan di formulasi khusus untuk rantai sepeda. TIDAK MENGANDUNG unsur kimia yang berbahaya untuk sepeda anda. Aman untuk digunakan semua merk dan jenis sepeda.\n\nCara pakai sangat mudah: bersihkan dahulu rantai yang ingin di lumasi (sebaiknya gunakan Otobi Chain Cleaner), tetes Otobi Chain Lube secukupnya.	35000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349078113-7gp9bv6.jpg	Perawatan Sepeda	0	2026-04-28 04:04:42.328	2026-04-28 04:04:54.933
prod_1777349278101	OTOBI Bike Chain Cleaner 100ml	Otobi Chain Cleaner / Degreaser - Pembersih Rantai Sepeda.\n\nTerbuat dari bahan dasar yang sangat aman untuk rantai dan permukaan sekeliling rantai sepeda. TIDAK MENGANDUNG unsur kimia yang berbahaya seperti: ammonia, acid atau HF (air keras) yang dapat merusak lapisan sepeda anda.\n\nCara pakai sangat mudah: semprot ke bagian rantai yang kotor, seka dengan lap.\n\nATAU, jika sangat kotor dan perlu dibersihkan dengan lebih lagi, semprot, gosok dengan sikat, lalu lap dengan lap yang sudah disediakan. Sikat tidak termasuk paket, bisa menggunakan sikat gigi.\n\nUsahakan untuk tidak mencuci rantai sepeda dengan air, karena air yang dibiarkan mengering akan menimbulkan mineral deposit dan karat.\n\nSebaiknya gunakan Otobi Bike Chain Lube sehabis dibersihkan, agar rantai sepeda selalu ter-lumasi dan tidak berkarat.	35000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349273628-pgeb0t9.jpg	Perawatan Sepeda	0	2026-04-28 04:07:58.103	2026-04-28 04:08:05.015
prod_1777349674383	OTOBI Black Beauty 100ml	Back to Black - Semir Permanen Trim Plastik Kusam Dressing Cairan.\n\nSemir untuk trim atau plastik hitam yang kusam pada kendaraan. Cukup diaplikasikan sekali setahun. Asal kendaraan dicuci dengan sabun yang benar, produk akan tahan 1 tahun. Tahan lama - produk kualitas tinggi!\n\nKEGUNAAN:\n\n- Sangat optimal untuk mengembalikan kepekatan warna di trim yang sudah kusam.\n\n\nCARA PENGGUNAAN:\n\n1. Harap menggunakan sarung tangan, karena produk mengandung cat.\n\n2. Aplikasikan cairan pada bagian yang ingin dikilapkan.\n\n3. Tuang sedikit demi sedikit, jika terlalu banyak, tinggal di lap dengan menggunakan lap kering.\n\n4. Ulangi proses sampai memperoleh hasil yang maksimal.	55000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349669491-o8efmzh.jpg	["Perawatan Kendaraan","Restorasi Perawatan Trim"]	0	2026-04-28 04:14:34.391	2026-04-29 10:38:38.199
prod_1777349957609	OTOBI Opticoat 9H Nano Ceramic Coating 30ml	Opticoat 9H Nano Ceramic Coating by Otobi - 30ml ORIGINAL untuk mobil dan motor.\n\nCeramic coating yang sudah kami rancang, dan buktikan sendiri keampuhannya, anti gores dan proteksi maksimal untuk kendaraan anda. Opticoat kami mudah digunakan, baik untuk end user atau professional.\n\nEfek daun talas (hydrophobic effect) yang luar biasa, pemakaian mudah, proteksi anti gores maksimal.\n\nSETIAP PEMBELIAN TERMASUK:\n\n- 30 ml Otobi Opticoat (cukup untuk 1 mobil, 2-3 layer per mobil).\n\n- 2 kain suede.\n\n- 1 aplikator block / pad.\n\n- 2 kain microfiber 40x40.	179999.00	30	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777349953239-yvvedia.jpg	["Coating Kendaraan","Perawatan Body","Perawatan Kendaraan"]	0	2026-04-28 04:19:17.61	2026-04-29 10:39:23.158
prod_1777100160851	OTOBI Heavy Duty Degreaser 250ml	Pembersih maksimal untuk noda oli dan kotoran membandel pada eksterior kendaraan. Cocok untuk digunakan sebagai pembersih ruang mesin, kaki-kaki, velg, dan undercarriage (kolong) mobil.\n\nKEGUNAAN:\n\n- Sangat optimal digunakan pada bagian eksterior kendaraan.\n\n- Membersihkan noda membandel pada exterior kendaraan.\n\n- Membersihkan kotoran, grease, oli pada eksterior mobil bagian mesin, undercarriage (kolong) dan sela-sela kendaraan.\n\n- Aman digunakan pada bagian plastik, chrome, metal, selang, dan karet.	55000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777100154637-42rwex7.jpg	["Perawatan Mesin","Perawatan Ban dan Velg","Perawatan Kendaraan"]	0	2026-04-25 06:56:00.873	2026-04-29 09:15:21.889
prod_1777282217723	OTOBI Top Coat 250ml	Otobi Top Coat - Ceramic Coating Spray Care (untuk perawatan kendaraan yang sudah di ceramic coating).\n\nKegunaan:\n\nUntuk merawat, dan menambah umur ceramic coating. Boosting hydrophobic effect (efek daun talas) di setiap pemakaian. Pemakaian dapat dilakukan 1 bulan sekali. Coating akan lebih awet, warna dan kilap akan terjaga.\n\nSARAN KAMI:\n\nCeramic coating juga dapat dirawat dengan sabun PH Netral / Balance, teknik cuci mobil yang baik dan tidak menggores, lap dengan microfiber berkualitas, agar coating tidak terkikis. Mobil yang sudah di coating tidak akan menjadi otomatis anti gores / baret dan jamur. Ceramic coating harus terus dirawat dengan TEKNIK cuci yang baik dan perawatan kendaraan yang benar, agar awet dan terus terjaga.\n\nCARA PENGGUNAAN:\n\n1. Semprotkan Otobi Top Coat pada bagian yang ingin di-proteksi.\n\n2. Ratakan menggunakan lap.\n\n3. Buff secara merata dengan bagian lap yang kering.\n\n4. Ulangi proses sampai memperoleh hasil maksimal.	60000.00	250	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777282214126-7t4x25a.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-27 09:30:17.74	2026-04-29 10:33:28.012
prod_1777283017898	OTOBI Carnauba Fusion Wax 100ml	Carnauba Fusion Wax - OUR MOST ADVANCED WAX! \n\nFungsi: pengkilap body mobil, motor (cat kendaraan). Bisa di aplikasikan di hampir semua permukaan: asalkan permukaan nya glossy / ada clear coat nya. \n\nKeunggulan:\n\n1. No curing time technology: tidak perlu ditunggu. Oles dan langsung lap. Sebaiknya kerjakan bagian per panel.\n\n2. Menyamarkan baret halus - swirl halus tersamar dengan mudah.\n\n3. High gloss, adds depth - warna hitam akan menjadi semakin hitam pekat, warna merah, kuning, biru, dan lainnya akan jadi lebih menyala. Warna terang akan jadi sangat glossy. Bahasa umum nya: KINCLONG.\n\n4. Light cleaning agent: membersihkan kotoran ringan.\n\n5. Carnauba and polymer blend: GLOSS and DEPTH in one easy application.\n\nCara pakai:\n\n**Kocok produk sebelum digunakan, oles langsung lap. Sebaiknya kerjakan bagian per panel.\n\n1. Bersihkan dulu bagian yang ingin dikilapkan.\n\n2. Oles Carnauba Fusion Wax dengan pad secukupnya.\n\n3. Hapus wax dengan lap yang sudah disediakan.\n\nFrekuensi aplikasi dapat disesuaikan dengan kondisi cuaca, frekuensi cuci, dan lainnya. Aplikasikan produk lebih sering jika kendaraan sering diparkir di luar, cenderung sering terkena hujan. Produk dapat di aplikasikan setiap 2-3 bulan sekali.	55000.00	100	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777283013668-gweulwr.jpg	["Perawatan Kendaraan","Coating Kendaraan","Perawatan Body"]	0	2026-04-27 09:43:37.906	2026-04-29 10:34:50.952
prod_1777351578788	OTOBI Premium Polish + Correction Compound 100ml	Penghilang Baret Cat Mobil & Motor.\n\nSpesifikasi :\n\n- Correction Compound (Step 1 untuk Paint Correction).\n\n- Premium Polish (Step 2 untuk Paint Correction).\n\n- Compound bisa digunakan dengan busa poles tipe cutting (untuk menghilangkan baret).\n\n- Polish bisa digunakan dengan busa poles tipe polishing (medium soft) - untuk menghilangkan sisa compound, mengembalikan kepekatan warna, dan sisa baret dari compound.\n\n- Bisa juga untuk poles tangan.\n\nAnjuran untuk poles tangan:\n\nPoles dengan tangan tentunya tidak akan secepat dan se-sempurna poles dengan mesin. Karena mesin berputar di RPM tinggi, tentunya hasil akan lebih optimal dan sempurna dengan mesin. Poles dengan tangan akan menghilangkan 90-95% paint defect. \n\nSetiap Pembelian Termasuk:\n\n1x 100ml Otobi Correction Compound.\n\n1x 100ml Otobi Premium Polish.\n\n2x Applicator Pad.	120000.00	200	https://xbyfhsknjuhsoznfmsrr.supabase.co/storage/v1/object/public/uploads/1777351574117-e4f370d.jpg	["Perawatan Kendaraan","Kebutuhan Poles","Perawatan Body"]	0	2026-04-28 04:46:18.796	2026-04-29 10:35:47.001
\.


--
-- Data for Name: Promo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Promo" (id, title, description, image, "discountPct", "isActive", "startDate", "endDate", "createdAt", "updatedAt", categories, code, "minOrder", "productIds", type) FROM stdin;
promo_1776689009728	test	test		10	f	\N	\N	2026-04-20 12:43:29.729	2026-05-08 06:16:20.842	[]	\N	0	[]	ALL
\.


--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."User" (id, name, email, password, phone, address, "areaId", "areaName", role, "createdAt", "updatedAt", "isVerified") FROM stdin;
u_1777442393803_0yj4d77	dzulfikar adam	muciwadam77@gmail.com	$2b$12$O11oY7CsBqTuJGe67xhRyehjU3hP7evS2TvXzloolWzABTVxOmu1q	\N	\N	\N	\N	USER	2026-04-29 05:59:53.814	2026-04-29 06:01:30.857	t
u_1777442661818_hw2d117	dzulfikar adam 	adamdxz07@gmail.com	$2b$12$xNWBYZvCi5WsVrkWPhAhv.PykqtjJS2ltq7PeptqgQegC1SqG/x1C	\N	\N	\N	\N	USER	2026-04-29 06:04:21.84	2026-04-29 06:28:12.856	t
u_1777546402961_g67znoz	test	muciwmemo@gmail.com	$2b$12$0TOZASNTBSknSqcVerHan.Ivpd88KrVrz9jCTNA4S2RWRavrI3qlS	\N	\N	\N	\N	USER	2026-04-30 10:53:22.963	2026-04-30 10:53:22.963	f
u_1777542910647_5j5aw3e	Admin Malik	akbarwibisono1@gmail.com	$2b$10$mSdSjNvVPZCh9r9cf5ey6OjT4FXr8paFZThCP6tYjlDBJZpmUIkBG	\N	\N	\N	\N	ADMIN	2026-04-30 09:55:10.665	2026-05-11 02:48:09.545	t
u_1781494558404_0h0pi4j	dzulfikar adam sangaji	dzulfikar.adam07@gmail.com	$2b$12$BJ41HsqfGB5uSlC9UFTG7uVu7rW.Ty3v6GHKS8xVoIpEzCeAoFbzm	087814111808	PERUM TCI BLOK J12 NO 20 RT004/005	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	USER	2026-06-15 03:35:58.441	2026-06-20 13:49:55.917	t
admin_1775461179583	Admin Muciw	muciw@otobi.com	$2b$12$fUIo7sxsZWLxNPBD17LipuscES5Ugh0r4MCDBUB7vQpSzOXZINmfi	08985309450	jalan gelatik kav blok h no 157	IDNP3IDNC103IDND120IDZ42415	Cilegon, Cilegon, Banten. 42415	ADMIN	2026-04-06 07:39:39.591	2026-06-16 04:36:14.171	t
u_1797037583858_wd4f1uz	Test	test@gmail.com	$2b$10$CxEtBeBZl7avWRTEVOkxFuabVfKdZFRud86Ubf88uZitWJHWnSyhy	6123233728371	Jl. Bandung	IDNP9IDNC22IDND2071IDZ40111	Sumur Bandung, Bandung, Jawa Barat. 40111	USER	2026-12-12 01:06:23.86	2026-12-12 01:10:52.223	t
\.


--
-- Data for Name: VerificationToken; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."VerificationToken" (id, email, code, "expiresAt", "createdAt") FROM stdin;
cmold8euv000209jj768evs9j	muciwmemo@gmail.com	124380	2026-04-30 11:08:23.17	2026-04-30 10:53:23.383
\.


--
-- Data for Name: WishlistItem; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."WishlistItem" (id, "userId", "productId", "createdAt") FROM stdin;
\.


--
-- Name: Blog Blog_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Blog"
    ADD CONSTRAINT "Blog_pkey" PRIMARY KEY (id);


--
-- Name: CartItem CartItem_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_pkey" PRIMARY KEY (id);


--
-- Name: LinkItem LinkItem_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."LinkItem"
    ADD CONSTRAINT "LinkItem_pkey" PRIMARY KEY (id);


--
-- Name: Order Order_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_pkey" PRIMARY KEY (id);


--
-- Name: PasswordResetToken PasswordResetToken_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PasswordResetToken"
    ADD CONSTRAINT "PasswordResetToken_pkey" PRIMARY KEY (id);


--
-- Name: Product Product_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_pkey" PRIMARY KEY (id);


--
-- Name: Promo Promo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Promo"
    ADD CONSTRAINT "Promo_pkey" PRIMARY KEY (id);


--
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- Name: VerificationToken VerificationToken_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."VerificationToken"
    ADD CONSTRAINT "VerificationToken_pkey" PRIMARY KEY (id);


--
-- Name: WishlistItem WishlistItem_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_pkey" PRIMARY KEY (id);


--
-- Name: Blog_slug_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "Blog_slug_key" ON public."Blog" USING btree (slug);


--
-- Name: CartItem_userId_productId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "CartItem_userId_productId_key" ON public."CartItem" USING btree ("userId", "productId");


--
-- Name: Order_biteshipOrderId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "Order_biteshipOrderId_key" ON public."Order" USING btree ("biteshipOrderId");


--
-- Name: Order_xenditInvoiceId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "Order_xenditInvoiceId_key" ON public."Order" USING btree ("xenditInvoiceId");


--
-- Name: PasswordResetToken_email_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "PasswordResetToken_email_idx" ON public."PasswordResetToken" USING btree (email);


--
-- Name: PasswordResetToken_token_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "PasswordResetToken_token_key" ON public."PasswordResetToken" USING btree (token);


--
-- Name: Promo_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "Promo_code_key" ON public."Promo" USING btree (code);


--
-- Name: User_email_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);


--
-- Name: VerificationToken_email_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "VerificationToken_email_idx" ON public."VerificationToken" USING btree (email);


--
-- Name: WishlistItem_userId_productId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "WishlistItem_userId_productId_key" ON public."WishlistItem" USING btree ("userId", "productId");


--
-- Name: CartItem CartItem_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CartItem CartItem_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."CartItem"
    ADD CONSTRAINT "CartItem_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: WishlistItem WishlistItem_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: WishlistItem WishlistItem_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."WishlistItem"
    ADD CONSTRAINT "WishlistItem_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict copAN2k2MuQutrhSsw8gk1flOcarAhS100a4JShA1ZVIpPyjfMJsLIvfYdFPElw

