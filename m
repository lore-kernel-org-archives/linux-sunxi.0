Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144386;
	b=3VQwNPofoq36fWMie+DYQArS2yWtu//VAnnsxok5sJhsUIpQP/4+K6ToP/fR5f5zjr1x
	 C8EKGBkfo9t9xNFLGJxXE4rtMBkxJ/DE3KGK9wNYjNVKk1hol4RP/EemQHads9WZmsALF
	 GlCeDZyBaZkemW1Q42IFgnnF11Uyh79XYD/CRG9GsF67xZQSRYlYgNfmaEQmYY2Hb7fio
	 //3CDegRSOdsP7brVUgGbpANznErwul7h5lq1F5jfOHyJIUzas3dWXK9PQgU2mfxQ2hkq
	 Fij3DhM9lTaUgDS75IctLiOjzCQ0iGiHBlxRrNuzCbczl4BCsuzpJywnYZ/VKQ3y7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144386;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 References:X-Priority:X-GUID:X-Has-Attach:X-Mailer:Mime-Version:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yxbWGES3B+cf47NK7ZhaMv9E3ehPSjArNaHCYxyEqN0=;
	b=Acf24l1u/0Rva8GshsXK6jUJm9fQGoDZxXTydkp82z6KjvJs2kUO3ljYrVCdCEjnytEL
	 8lkM3bCWzygX18s1Eyn4Db1UvruXQBBWKs/qYQPdJyGPod7Z0NFg8txcy4JBxRjizHjyr
	 2Q+V4EoFoMqNTyna6gx+DB/rI4Hp5ywJ7ZuVt/q6ZmpWMSUsl3LlUmM+30XEBBi7Wm3k7
	 EOs5+BoS2TmBZyENOsrBUrBtw68ZCJ/YZc7BTU/7G55S7gapaowgDrFdlnOzF8KuwBttU
	 GVL7slz3Z3r1vpwuIT27FR+HANscXjVxQB3c/9KB1rSwiCEVpX5eO7XcVMAySFj7iPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="ftgzFVw/";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172FB606A322
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 16:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ftgzFVw/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Mime-Version:Message-ID:
	Content-Type; bh=yxbWGES3B+cf47NK7ZhaMv9E3ehPSjArNaHCYxyEqN0=;
	b=ftgzFVw/cZ1PjAtF5nZMs4JYpS+j9u+ZBRUHh+fB5pwRKfIH48h77f3rpmY7kv
	g0R6UUIMBjAz9DxV6O/0ZXg0nVH5zG5RzE1ef6vk1Rn3E+JV31AvyG+UAfqWDavN
	8oRbtEYbROsbvfc4fD1siX4RLsn9WtLMz8K2YkiRzMGfY=
Received: from roberpc1 (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAXnNjj_A5rgTWcKw--.2587S2;
	Wed, 02 Dec 2026 00:59:16 +0800 (CST)
Date: Wed, 2 Dec 2026 00:59:15 +0800
From: "roberhu001@163.com" <roberhu001@163.com>
To: jernej.skrabec <jernej.skrabec@gmail.com>, 
	wens <wens@kernel.org>, 
	samuel <samuel@sholland.org>, 
	linux-sunxi <linux-sunxi@lists.linux.dev>
Cc: robh <robh@kernel.org>, 
	krzk+dt <krzk+dt@kernel.org>, 
	conor+dt <conor+dt@kernel.org>, 
	mripard <mripard@kernel.org>, 
	devicetree <devicetree@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, 
	linux-sunxi <linux-sunxi@lists.linux.dev>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
References: <20261129172027.2410-2-roberhu001@163.com>, 
	<quIurHd-R0WRtNR-ot2NWA@gmail.com>
X-Priority: 3
X-GUID: 74063672-02EB-4B5F-A2DC-AE03F9425E2E
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.375[cn]
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Message-ID: <202612020059155300100@163.com>
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
X-CM-TRANSID:_____wAXnNjj_A5rgTWcKw--.2587S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFW5GF18Xr13Zry7GF48JFb_yoW5Zr47pF
	ZakF18tFWFqw1a9397W3WxCr15XryUXa1YkFWDXr92qrs8CF1FgrsIkwn09a4UAr48ZFWF
	9F409w1Fkr1vv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRPfH8UUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6AbWcmsO-OasdwAA3u

SGkgSmVybmVqLAoKVGhhbmsgeW91IGZvciB0YWtpbmcgdGhlIHRpbWUgdG8gcmV2aWV3IHRoaXMg
c2VyaWVzLgooUmVzZW5kaW5nIGluIHBsYWluIHRleHQgYXMgbXkgbW9iaWxlIGNsaWVudCBhY2Np
ZGVudGFsbHkgaW5jbHVkZWQgYW4gSFRNTCBwYXJ0IGVhcmxpZXIuKQoKVGhlIE1SLURIVjMgVjEu
MCBpcyBhIGNvbW1lcmNpYWwgZW1iZWRkZWQgYm9hcmQgbWFudWZhY3R1cmVkIGFuZCB1c2VkIGlu
IENoaW5hICh3aXRoICJNUi1ESFYzX1YxLjAiIHByaW50ZWQgb24gdGhlIFBDQiBzaWxrc2NyZWVu
KS4gQmVjYXVzZSBpdCBpcyBhbiBPRU0vQjJCIGJvYXJkIGRpc3RyaWJ1dGVkIGRvbWVzdGljYWxs
eSBpbiBDaGluYSByYXRoZXIgdGhhbiBzb2xkIG9uIGludGVybmF0aW9uYWwgRW5nbGlzaCByZXRh
aWwgd2Vic2l0ZXMsIGl0IGRvZXMgbm90IHNob3cgdXAgb24gR29vZ2xlIHNlYXJjaC4KCkkgaGF2
ZSB1cGxvYWRlZCBhIGhpZ2gtcmVzb2x1dGlvbiBjbG9zZS11cCBwaG90byBvZiB0aGUgcGh5c2lj
YWwgUENCIGhlcmUgZm9yIHZlcmlmaWNhdGlvbjoKaHR0cHM6Ly9maWxlcy5jYXRib3gubW9lL25t
NWdtYy5qcGcKCkFzIHNob3duIGluIHRoZSBwaG90bywgdGhlIGV4YWN0IG9uYm9hcmQgY29tcG9u
ZW50IG1hcmtpbmdzIGFyZToKLSBQQ0IgU2lsa3NjcmVlbjogTVItREhWM19WMS4wCi0gU29DIChV
MSk6IEFsbHdpbm5lciBWM3MgKFI0MDU0QkIgMjc0MSkgd2l0aCAyNE1IeiBtYWluIGNyeXN0YWwg
KFkxKSBhbmQgMzIuNzY4a0h6IFJUQyBjcnlzdGFsIChYMSkKLSBTUEkgTkFORCBGbGFzaCAoVTYp
OiBXaW5ib25kIDI1TjAxR1ZaRUlHIChXMjVOMDFHViwgMUdiaXQgLyAxMjhNQiBTUEkgTkFORCBj
b25uZWN0ZWQgdG8gU1BJMCkKLSBTZXJpYWwgQ29uc29sZSAoSjEyKTogMy1waW4gaGVhZGVyIGxh
YmVsZWQgUlgwIC8gVFgwIC8gR05EIChVQVJUMCkKCklmIGhlbHBmdWwsIEkgY2FuIGFsc28gYWRk
IHRoZXNlIGhhcmR3YXJlIGRldGFpbHMgaW50byB0aGUgY29tbWl0IG1lc3NhZ2UgaW4gdjIuIFBs
ZWFzZSBsZXQgbWUga25vdyBpZiB0aGlzIGxvb2tzIGdvb2QgdG8gcHJvY2VlZCB3aXRoIHRoZSBy
ZXZpZXcuCgpCZXN0IHJlZ2FyZHMsClp1bnlpIEh1CgoKcm9iZXJodTAwMUAxNjMuY29tCgoKCsKg
CgoKCkZyb206wqBKZXJuZWrFoGtyYWJlYwoKCgpEYXRlOsKgMjAyNi0xMi0wMcKgMDI6MzgKCgoK
VG86wqBDaGVuLVl1IFRzYWk7IFNhbXVlbCBIb2xsYW5kOyBsaW51eC1zdW54aQoKCgpDQzrCoFJv
YiBIZXJyaW5nOyBLcnp5c3p0b2YgS296bG93c2tpOyBDb25vciBEb29sZXk7IE1heGltZSBSaXBh
cmQ7IGRldmljZXRyZWU7IGxpbnV4LWFybS1rZXJuZWw7IGxpbnV4LXN1bnhpOyBsaW51eC1rZXJu
ZWw7IFp1bnlpIEh1OyBadW55aSBIdQoKCgpTdWJqZWN0OsKgUmU6IFtQQVRDSCAxLzJdIGR0LWJp
bmRpbmdzOiBhcm06IHN1bnhpOiBBZGQgQWlMaWFuIE1SLURIVjMgYm9hcmQKCgoKRG5lIG5lZGVs
amEsIDI5LiBub3ZlbWJlciAyMDI2IG9iIDE4OjIwOjI2IFNyZWRuamVldnJvcHNraSBzdGFuZGFy
ZG5pIMSNYXMgamUgWnVueWkgSHUgbmFwaXNhbChhKToKCgoKPiBBZGQgdGhlIGFpbGlhbiB2ZW5k
b3IgcHJlZml4IGFuZCBkb2N1bWVudCB0aGUgTVItREhWMyBWMS4wIGJvYXJkCgoKCj4gY29tcGF0
aWJsZSBzdHJpbmcuCgoKCsKgCgoKCkJlZm9yZSBnb2luZyBpbnRvIHJldmlldywgd2hlcmUgY2Fu
IEkgZmluZCBhbnkgaW5mbyByZWdhcmRpbmcgdGhpcwoKCgpib2FyZD8gR29vZ2xlIGRvZXNuJ3Qg
ZmluZCBhbnl0aGluZy4KCgoKwqAKCgoKQmVzdCByZWdhcmRzLAoKCgpKZXJuZWoKCgoKwqAKCgoK
PgoKCgo+IFNpZ25lZC1vZmYtYnk6IFp1bnlpIEh1IDxyb2Jlcmh1MDAxQDE2My5jb20+CgoKCj4g
LS0tCgoKCj7CoCBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvYXJtL3N1bnhpLnlh
bWzCoMKgwqDCoMKgwqAgfCA1ICsrKysrCgoKCj7CoCBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwgfCAyICsrCgoKCj7CoCAyIGZpbGVzIGNoYW5n
ZWQsIDcgaW5zZXJ0aW9ucygrKQoKCgo+CgoKCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9hcm0vc3VueGkueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9hcm0vc3VueGkueWFtbAoKCgo+IGluZGV4IDI4NDM3YzQ3YWMwMS4uZjkx
YzdmNjE1OWYwIDEwMDY0NAoKCgo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy9hcm0vc3VueGkueWFtbAoKCgo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9hcm0vc3VueGkueWFtbAoKCgo+IEBAIC01NzksNiArNTc5LDExIEBAIHByb3BlcnRp
ZXM6CgoKCj7CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC0gY29uc3Q6IGFsbHdpbm5lcixtazgwOGMK
CgoKPsKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLSBjb25zdDogYWxsd2lubmVyLHN1bjdpLWEyMAoK
Cgo+wqAKCgoKPiArwqDCoMKgwqDCoCAtIGRlc2NyaXB0aW9uOiBNUi1ESFYzIFYxLjAKCgoKPiAr
wqDCoMKgwqDCoMKgwqAgaXRlbXM6CgoKCj4gK8KgwqDCoMKgwqDCoMKgwqDCoCAtIGNvbnN0OiBh
aWxpYW4sbXItZGh2MwoKCgo+ICvCoMKgwqDCoMKgwqDCoMKgwqAgLSBjb25zdDogYWxsd2lubmVy
LHN1bjhpLXYzcwoKCgo+ICsKCgoKPsKgwqDCoMKgwqDCoMKgIC0gZGVzY3JpcHRpb246IE1TSSBQ
cmltbzgxIFRhYmxldAoKCgo+wqDCoMKgwqDCoMKgwqDCoMKgIGl0ZW1zOgoKCgo+wqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCAtIGNvbnN0OiBtc2kscHJpbW84MQoKCgo+IGRpZmYgLS1naXQgYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwgYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwKCgoKPiBp
bmRleCA1NDcxYTA2ZjkzZjEuLjgwMzE1ZmQ4NjBiOSAxMDA2NDQKCgoKPiAtLS0gYS9Eb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwKCgoKPiArKysg
Yi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwK
CgoKPiBAQCAtNzYsNiArNzYsOCBAQCBwYXR0ZXJuUHJvcGVydGllczoKCgoKPsKgwqDCoMKgwqAg
ZGVzY3JpcHRpb246IEFlcm9mbGV4IEdhaXNsZXIgQUIKCgoKPsKgwqDCoCAiXmFlc29wLC4qIjoK
CgoKPsKgwqDCoMKgwqAgZGVzY3JpcHRpb246IEFFU09QIEVtYmVkZGVkIEZvcnVtCgoKCj4gK8Kg
ICJeYWlsaWFuLC4qIjoKCgoKPiArwqDCoMKgIGRlc2NyaXB0aW9uOiBBaUxpYW4KCgoKPsKgwqDC
oCAiXmFpcm9oYSwuKiI6CgoKCj7CoMKgwqDCoMKgIGRlc2NyaXB0aW9uOiBBaXJvaGEKCgoKPsKg
wqDCoCAiXmFsLC4qIjoKCgoKPgoKCgrCoAoKCgrCoAoKCgrCoAoKCg==

