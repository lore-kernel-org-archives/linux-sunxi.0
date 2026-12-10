Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900969;
	b=uHRl7C3F2WOhH4xWpMB/8A4us6XIvloxAytM8cvONthJa6bDFxoPyjjiotN6p8qgzAA3
	 02EPEoCK/5rjXH3g5czLoRk2SVnHtquP3a04pCcj5yuTdAMJHqCjXGfYMXpRCT/LCSrGX
	 uAQzyvZMmly1f503ZGCXMU0OkpODhba7atOOfxNENtz4w6Mcr3thxEu0aZkCzCpvr/kM5
	 4izHeZjqnm8F6U3TODJTPV3QP9LFSXC+uw9KVQMekK4J5grGHxjL49rUlkEinotncJzPx
	 WLpBrT7Haif3AUACaIcMFQpFgITlLk2dVZzGKcOqQ76tUBNDKYaBsoEJQMapV12Pm8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
	b=QKXaHVuN52fguvGdoRFnIza/YXonVy4uOhiC7uy+SMj3QLjIKyDUYT+OeB0iUN8yQmHo
	 slpurL7PUMHwMqo8j6FWA9NtdhQIfDnPHPS0Yu/fqf40b1k9T9s/X/+S4v+B1tnYkOmtg
	 dHJSqoMKPy7VCEg1qrHYn97oke515PziURDztZkazsBrP03rFVLZQqOemYiPJ2KI7MHCH
	 tcn+pfT5KjwtNoU3QNUl9UHClODkc+YIn8mfntjsR9lhwkKlWPtekRahGxjkjTTMcCCxx
	 rGUCnYOhOQr/ZV/9WjKwg6+HC4vO4Y308D03Zkd0JjMPQqXkmFxQX4VD54VViqQZUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vj+hlCud;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gptxXWsn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909F5606A687
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909F5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vj+hlCud;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gptxXWsn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7qKu6513613
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4R9l1dTRz6ZCRNoWvIyd0Hsm
	GxUOwcAx7RXU1FC/oFA=; b=Vj+hlCudniIiJarPZaogobhR6scHr9VHgvzig5Ir
	Bs6UCbqz6Su391H9n2QkJpOiGHOyptGVenjuscyKGCutDm64NOL2Md5FLrhEZXwm
	K7AhLZhXPl01uZOd70AyR9V0NW1zHd0xGZ3btcK4u8JxwxsrCU4D+qS/Q4wESokd
	KCNcgzudZqJn91pF6BwantY/g50LEr0b7Mzx0PzccSPb24rfoQpwYJLuzBdESCtC
	GNVO5TI0DSdwN2NlIBIqsvIF4nox/b6/XnjTjjyVTRfoNzD9gjntTKliYqwOpZA4
	Km8+X9endBKdbPzmByo0IGwStPzT3ub7uRNtI1e4GJStCw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3f2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:09:27 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc10da5ad4so433900137.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900967; x=1797505767; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
        b=gptxXWsnoEaLNNInvlZ8pDpeoEXD7A0N/RstB1NDm4a5YL4/koPPKgF65k9A0BT9/x
         4ocvJ3JyUXoDuqP05hQd3LZa/wxhU9s56PIzn52zdF5K84s0/YKPT4yaQr+k3dXDRCl2
         oyAfrWRIDgzq9fcCMxBlK2197nd9pwmvY6GMUlOKoUpgaOsurFfHgo9Vr/q1FWQZl5Mz
         +GJqRaPop0M5g6nMUpD1Xj1W+6dChiRqShliaj6DbdFe5ncMRdGuwVUeD3uvM8DhLwM+
         8SrIU+O0cZykGoA/MQQbpe3QR3G8k/UjTEMedNTTrk1l6rQbb1OSfjLGjogJK0qoqH74
         plNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900967; x=1797505767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4R9l1dTRz6ZCRNoWvIyd0HsmGxUOwcAx7RXU1FC/oFA=;
        b=pPE/UTyNHGw+bsqRMSKGAN76mXhfJaZrAz1jP/Ancqrns3rQssFSdezP+wJWH5CL1E
         UzZ2LedUFI92RWSqSa/ulUVMpxClYYKR1XvkgtllqzwCO6iaDawExIWYAAFB13QuZcED
         DKKxPfN3zym4q6H3IGNEvqdfYb5jZUIa7iMZxlA5vpjyZ+jcOhwmcSieLivZNH0f+U3f
         drqZXLSEm2GKNaWhngzdTDE6AShgLOy9VpP1+wUrcIAcAgVO/2g+VIuatsKIPPmoiV4C
         x6rxv6ACUtNiTaPTcnAkLtW98XGPs45o4w9d0bdUQEEItyHKRlMRlXTzSxyPq49LpAbs
         bQxw==
X-Forwarded-Encrypted: i=1; AL+hErEIh079kSMIe/Bxqc+hMiF3HCrsKJ8oGzoibiqfHL/5Lm3TImLvf9ujiiBey0CdXjABqG+yxnWOWyNwZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+Vutc6Uydipgjhu+hY/z6ZivThu3fIj4EIQiQ1CAIQuF6cbjW
	uS8Z6nj+jZY0On6NmFvq/V0U75m+eF6KFn6UfedcG83/I5/rjlBOK8SeQ5Vna/YUXfd1MSZz4Qd
	RZBzoh5hsJ3b9a5mCQZwnnE3CM/+LbLxvWNZ7JOqJVYMftpjw4f//FJNLj4wNstwKT6Q8+PAicA
	==
X-Gm-Gg: AZFdTZfcOKni4bWi9crCAh8oW0wiKGA0KGQ2OH2xnGtaht5AMS4c3f9e0vUVy8ASZ/G
	xoSmjys5An26KwAOd6DV0si63J0yAFi94JfIdcOWZ8TLMIM1J3gXB28EQe68i6KWmkczd8taPbX
	l2NPakdtyTzbV4GPWE4Yl8bUHtg9YmcnPqPDfCTfMclVAaMhtklruSSRdJHDizK+dbQCBLrIJqF
	R/O5yvH5p7Z5eX4+LBXPXLXi2GBriKfZRLSztArFY0NvXjMPw6qzss17o6eyjAUlKEF9aPUqDws
	pdz5jdb9MDuJiLqGdiEMzBfANMRogmAqrPYTCTlbJo9v4QJakvCA7puaDQC2xYHbNparqjx/51Q
	nHdjP5s0avA06Y1zCtUYOR+yKREzA41wfd3B0SosyY+kAZkOUWg5jZF3/Bh0ymy8=
X-Received: by 2002:a05:6102:6890:b0:7db:451:6348 with SMTP id ada2fe7eead31-7db48e982f2mr2921958137.8.1796900966655;
        Thu, 10 Dec 2026 03:09:26 -0800 (PST)
X-Received: by 2002:a05:6102:6890:b0:7db:451:6348 with SMTP id ada2fe7eead31-7db48e982f2mr2921932137.8.1796900966064;
        Thu, 10 Dec 2026 03:09:26 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm13305555f8f.16.2026.12.10.03.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:09:25 -0800 (PST)
Date: Thu, 10 Dec 2026 12:09:24 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axqIZGWH8rGgdMA1@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <179686467423.3148.4449783753922969804@kernel.org>
 <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="hFT+Nmr3awUViw3Y"
Content-Disposition: inline
In-Reply-To: <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
X-Proofpoint-GUID: 8dkEWWnbumi965WC8SKxXuhLYY4Rg0Wb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXyl+SXH/fOk0j
 Bz8dSaGmHlxCVX8pqbEWKhvgFki8+OhjxRcCqNuRSvFOMPmkPKuypQxAdlrosxk9V0am6cEJWeB
 pT6gxmpabTAJL5vMOvOJyrEM7cORjzc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX+h45OR5XWX4+
 tfJYa5xDUhGVaP4r3BfMFe5rXxW2BNjjDPzGpDfk+dHylov0MZ1I760t9rtbfOcq1hCdkutKrR4
 R7/leYS4z368FOiMwVoU1ntw0NhHx3UBalAGflkVsSBQh7yd0B9n2Y2nxVHD6gviDrfuJds+RkI
 OXvb8PsjVx3STSBUeu/vwRjuypuACvFC3xE8d9C7mAFAzw6DVOCaDwESSs5o+y71JKr9VLVGvP+
 HDeJOFoMBv1wZ4cq2U0Uw8tyjScPznD4Dif/gz+MNQXXBLryinmOH699wOvnUWM4evBHBGWUF/o
 1j7VgkrLkpmySgS+TzEgkX3JxzYDb5knTfQpgiU83Iv9xkNFEP+ZLpkpNiGd82odj+NosAAUrjA
 vZIwIqhmE2Zku46Sm4062eT6A+FighQxZNvSQLtqtPWcb3voZJtWxH0W/mxpR3BHprE5G8M4khX
 OZUqf6MIgDJJi04sPAA==
X-Proofpoint-ORIG-GUID: 8dkEWWnbumi965WC8SKxXuhLYY4Rg0Wb
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a8867 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=mHaswUVHAAAA:8
 a=VwQbUJbxAAAA:8 a=HQhvVHQ0yU_2DQfHir0A:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=QEXdDO2ut3YA:10 a=EyZt6MSGPHtQkxrcgokA:9 a=-aSRE8QhW-JAV6biHavz:22
 a=q17kjr3EgrvRIzgHRMOb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

--hFT+Nmr3awUViw3Y
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Maxime Chevallier wrote:
> Hi,
>=20
> On 12/10/26 02:04, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] Four stmmac ethtool self-tests now fail every time:
> >   stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and=E2=80=A6
>=20
> > [Severity: Medium]
> > Does this break the filter tests in stmmac_selftests.c?
>=20
> Yes it does :
>=20
> https://minimaxwell.github.io/stmmac-ci/days/2026-12-08/series.html#s-30e=
572aea5dc-stmmac-selftests
>=20
> But, that's not a reason to reject this work though. If there's any
> issue here, it's the selftests.
>=20
> [cl|s]ashiko says to use netif_rx_mode_sync() in the selftests, so far
> it doesn't seem to be a function used in drivers, but for selftests I'd
> say this could be acceptable ?
>=20
> Lorenzo, can you add a fix for the selftests in this series ?
>=20
> Maxime
>=20

ack, I will fix it in v2.

Regards,
Lorenzo

--hFT+Nmr3awUViw3Y
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqIZAAKCRA6cBh0uS2t
rFF3AP9BTqj/MvKx/Tld/m1uUY8lxXsCWz+SMAx7o7zBiKOKwAD/RPhwt2uIgGf0
6bQ6Cp2GRoqkrTgzpUPivHb9of23FQE=
=DaoZ
-----END PGP SIGNATURE-----

--hFT+Nmr3awUViw3Y--
