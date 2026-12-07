Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658727;
	b=UMDX5LzlJ1ZYIxJL/QhNrDi9kcsRS8L5ycM2qJ4UtqRsVId1yjWSHw1yGQvT/9ce37wz
	 w4v+nu/QRSqiYtc/zHFkVu/RXPaV0mWgyPVg45Hetfk0l3fBgsio7gVXa5Rsc+RnTskcw
	 PKw4paWjZJB9Ah2Ui/z0lsnoHdvBOCy87kYiQ7CES9pJJEe5I3j4VtpXfRP4qr5MiEMZq
	 +PREt3xltzHxN+chyribunvWacTNkvQpWf+kRLsO+bMBGtmqMStk/AEr4cbIkriOokfLk
	 PcV70H2RPNgViu6e0Cr8BkcCa8dbKrYyjDxyCWiXpvFouARXpYZvXtY5We2bs1PzmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658727;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 References:X-Priority:X-GUID:X-Has-Attach:X-Mailer:Mime-Version:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=O22Cw8lXSGXlgdm3yMP3JNRdL5QTTtHn0pdojvhY4ro=;
	b=deweBW+EWL8iDGa84UQ6/Zfl88o9NjVrnYeRPig13P1/Yi3hKZN7Z4YJIJdIo7WEJXlz
	 MFIcKYI7BiJHKVTmqtbZotp4SnJv9XvOYTS1nkR2S8W2yygsyiFTzcz2XC4srcwkvT2X1
	 zedsYzZQoplCJmVmWK43fEzyv3tx6AFzCQ5Bb1AeUs1nWax93MZyePjpMSJyojB7QMzsN
	 o2lbZqvKLuSHfAfrmSjHIJMiZUsrO/tIsbCsM6WRdtRP2h886dX68J9AQL/OkT9sd5ky4
	 lDTUuAg9ulDMRzZsuKWEO4ELwqtiPOi2aSh/lfy/V2krcBrGWGk9yaU3PXD/oVfkwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vkx1gs8d;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B05A606A31D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 15:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B05A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vkx1gs8d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Mime-Version:Message-ID:
	Content-Type; bh=O22Cw8lXSGXlgdm3yMP3JNRdL5QTTtHn0pdojvhY4ro=;
	b=Vkx1gs8deuTCq2KS6eDkmMCLZL+7hs9pJkViGY4C5e1WE1XPtTESLPIoi1gfGD
	QrNX021h5OIzBMgjW/UiEe9ZRyAwedzu+V3H+GmVnO5oihZ2ZaoG3Hs7nxVwveqy
	kFt7SNbsMg1LxNgE13HhJiC9gLc/znuNgr1LLy1PiHNio=
Received: from roberpc1 (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXdHYN1hZrELLwKQ--.20046S2;
	Mon, 07 Dec 2026 23:51:41 +0800 (CST)
Date: Mon, 7 Dec 2026 23:51:40 +0800
From: "roberhu001@163.com" <roberhu001@163.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>
Cc: wens <wens@kernel.org>, 
	jernej.skrabec <jernej.skrabec@gmail.com>, 
	samuel <samuel@sholland.org>, 
	robh <robh@kernel.org>, 
	krzk+dt <krzk+dt@kernel.org>, 
	conor+dt <conor+dt@kernel.org>, 
	devicetree <devicetree@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, 
	linux-sunxi <linux-sunxi@lists.linux.dev>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	"Krzysztof Kozlowski" <krzk@kernel.org>
Subject: Re: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
References: <20261206024158.31959-1-roberhu001@163.com>, 
	<20261206024746.6838-1-roberhu001@163.com>, 
	<179661770935.531324.15521577899827993978.b4-reply@b4>
X-Priority: 3
X-GUID: 9806454F-E3C5-4218-8961-254E4303E41F
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.600[cn]
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Message-ID: <202612072351403950840@163.com>
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
X-CM-TRANSID:PygvCgBXdHYN1hZrELLwKQ--.20046S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4kJFW8Kw47Zr1DKw4DArb_yoW5JrWfpF
	Z3CFnrtFW8Zw13W397J3WxCr45Zw1kAa1akFWDWr97trsrCF1FqrnIkwn0kFyUAFWxuFWS
	vF409w1rKr4UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRdhL5UUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC5w0ZtGsW1g09RwAA3b

SGkgS3J6eXN6dG9mLAoKVGhhbmtzIGZvciB0aGUgcmV2aWV3LgoKImFpbGlhbiIgaXMgU2hlbnpo
ZW4gQWlsaWFuIFRlY2hub2xvZ3kgQ28uLCBMdGQuICjmt7HlnLPluILoib7pk77np5HmioDmnInp
mZDlhazlj7gpLAphbiBPRE0vT0VNIGNvbXBhbnkgYmFzZWQgaW4gU2hlbnpoZW4sIENoaW5hLiBU
aGUgTVItREhWMyBib2FyZCBpcyBvbmUgb2YKdGhlaXIgQWxsd2lubmVyIFYzcyBPRU0gZGVzaWdu
czsgdGhlIFBDQiBzaWxrc2NyZWVuIGlzICJNUi1ESFYzX1YxLjAiLgoKSSB3aWxsIHVwZGF0ZSB0
aGUgdmVuZG9yLXByZWZpeGVzLnlhbWwgZGVzY3JpcHRpb24gaW4gdGhlIG5leHQgcmV2aXNpb24K
dG8gdXNlIHRoZSBmdWxsIGNvbXBhbnkgbmFtZSBzbyBpdCBpcyBlYXNpZXIgdG8gaWRlbnRpZnku
CgpUaGFua3MsClp1bnlpIEh1CgoKwqAKCgoKRnJvbTrCoEtyenlzenRvZiBLb3psb3dza2kKCgoK
RGF0ZTrCoDIwMjYtMTItMDfCoDEyOjI4CgoKClRvOsKgWnVueWkgSHUKCgoKQ0M6wqBDaGVuLVl1
IFRzYWk7IEplcm5laiBTa3JhYmVjOyBTYW11ZWwgSG9sbGFuZDsgUm9iIEhlcnJpbmc7IEtyenlz
enRvZiBLb3psb3dza2k7IENvbm9yIERvb2xleTsgZGV2aWNldHJlZTsgbGludXgtYXJtLWtlcm5l
bDsgbGludXgtc3VueGk7IGxpbnV4LWtlcm5lbDsgS3J6eXN6dG9mIEtvemxvd3NraQoKCgpTdWJq
ZWN0OsKgUmU6IFtQQVRDSCB2MyAxLzJdIGR0LWJpbmRpbmdzOiBhcm06IHN1bnhpOiBBZGQgQWlM
aWFuIE1SLURIVjMgYm9hcmQKCgoKT24gMjAyNi0xMi0wNiAxMDo0NyArMDgwMCwgWnVueWkgSHUg
d3JvdGU6CgoKCj4gQWRkIHRoZSBhaWxpYW4gdmVuZG9yIHByZWZpeCBhbmQgZG9jdW1lbnQgdGhl
IE1SLURIVjMgVjEuMCBib2FyZAoKCgo+IGNvbXBhdGlibGUgc3RyaW5nLgoKCgo+CgoKCj4gVGhl
IE1SLURIVjMgVjEuMCBpcyBhIGNvbW1lcmNpYWwgQWxsd2lubmVyIFYzcyBPRU0vQjJCIGJvYXJk
IHVzZWQgaW4KCgoKPiBDaGluYS4gUENCIHNpbGtzY3JlZW4gcmVhZHMgIk1SLURIVjNfVjEuMCIu
CgoKCj4KCgoKPiBTaWduZWQtb2ZmLWJ5OiBadW55aSBIdSA8cm9iZXJodTAwMUAxNjMuY29tPgoK
Cgo+IC0tLQoKCgo+wqAgRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2FybS9zdW54
aS55YW1swqDCoMKgwqDCoMKgIHwgNSArKysrKwoKCgo+wqAgRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55YW1sIHwgMiArKwoKCgo+wqAgMiBmaWxlcyBj
aGFuZ2VkLCA3IGluc2VydGlvbnMoKykKCgoKPgoKCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvYXJtL3N1bnhpLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvYXJtL3N1bnhpLnlhbWwKCgoKPiBpbmRleCAyODQzN2M0N2FjMDEu
LmY5MWM3ZjYxNTlmMCAxMDA2NDQKCgoKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvYXJtL3N1bnhpLnlhbWwKCgoKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvYXJtL3N1bnhpLnlhbWwKCgoKPiBAQCAtNTc5LDYgKzU3OSwxMSBAQCBwcm9w
ZXJ0aWVzOgoKCgo+wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAtIGNvbnN0OiBhbGx3aW5uZXIsbWs4
MDhjCgoKCj7CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC0gY29uc3Q6IGFsbHdpbm5lcixzdW43aS1h
MjAKCgoKPsKgCgoKCj4gK8KgwqDCoMKgwqAgLSBkZXNjcmlwdGlvbjogTVItREhWMyBWMS4wCgoK
Cj4gK8KgwqDCoMKgwqDCoMKgIGl0ZW1zOgoKCgo+ICvCoMKgwqDCoMKgwqDCoMKgwqAgLSBjb25z
dDogYWlsaWFuLG1yLWRodjMKCgoKPiArwqDCoMKgwqDCoMKgwqDCoMKgIC0gY29uc3Q6IGFsbHdp
bm5lcixzdW44aS12M3MKCgoKPiArCgoKCj7CoMKgwqDCoMKgwqDCoCAtIGRlc2NyaXB0aW9uOiBN
U0kgUHJpbW84MSBUYWJsZXQKCgoKPsKgwqDCoMKgwqDCoMKgwqDCoCBpdGVtczoKCgoKPsKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgLSBjb25zdDogbXNpLHByaW1vODEKCgoKPiBkaWZmIC0tZ2l0IGEv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55YW1sIGIv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55YW1sCgoK
Cj4gaW5kZXggNTQ3MWEwNmY5M2YxLi44MDMxNWZkODYwYjkgMTAwNjQ0CgoKCj4gLS0tIGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55YW1sCgoKCj4g
KysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55
YW1sCgoKCj4gQEAgLTc2LDYgKzc2LDggQEAgcGF0dGVyblByb3BlcnRpZXM6CgoKCj7CoMKgwqDC
oMKgIGRlc2NyaXB0aW9uOiBBZXJvZmxleCBHYWlzbGVyIEFCCgoKCj7CoMKgwqAgIl5hZXNvcCwu
KiI6CgoKCj7CoMKgwqDCoMKgIGRlc2NyaXB0aW9uOiBBRVNPUCBFbWJlZGRlZCBGb3J1bQoKCgo+
ICvCoCAiXmFpbGlhbiwuKiI6CgoKCj4gK8KgwqDCoCBkZXNjcmlwdGlvbjogQWlMaWFuCgoKCsKg
CgoKCkdvb2dsZSBnaXZlcyBtZSBjb3NtZXRpY3MgY29tcGFueS4gQ29tbWl0IG1zZyB0ZWxscyAo
aGVscHMpIG5vaHRpbmcuLi4KCgoKwqAKCgoKQmVzdCByZWdhcmRzLAoKCgpLcnp5c3p0b2YKCgoK
wqAKCgoKLS0KCgoKS3J6eXN6dG9mIEtvemxvd3NraSA8a3J6a0BrZXJuZWwub3JnPgoKCg==

