Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638982;
	b=Y/edFhOaH8VHQte/Tx8FHKUh4fu2pGPPfp5dQusJJ+al+Qz3Ih0HDAIVBvm+GkNFSmCx
	 CErTgy1p3hR8/Yu5SOv6oUCCBnaD1l9oA514b/RPPVQeJs7gHlf8f5Z9PPac8gIZcacn9
	 FMfO6txp3ayEcNtt5AuSyeQz5Jp1z6hRSuDkvek0QIUv19zx0u4e2xihZbuKc8EW/ELWP
	 Oa4x35sq14ldQWU9vDCU/VYvJ7wJj0IGhJng5O092xs7Oft60H0mar581NKUfQOjmRX7J
	 GSUnRIFB2nTEbaH6i9NJHVAkT8FsnzVHpCeOjET3F5cngsLvDh0xN8ta+vIEjGdSnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
	b=vd0ewAdGm3wCVpc8tpM5PKj8ge+t+/Oj+S4Egf7nT7ZDF/AprKKtQErgd4H7W1s4LAQg
	 Ho0pNT/sRiHDoXl0pGTBvHRZLpDvzgYBUnjHK/GqHLGKaqnC5CGc40ZyyjWDD1uahzlla
	 z2C783w6MZDj5fxjk59rACxivAAakMSjoPtS0pAfV1AxUIZCBB4OTeXWnAf66ectUbs2w
	 AuNolU6isVUH1osvRhfV+700vXnBGhiTSlBpZdvCL2VkDDMO+GwVWuXDWHP3VPneykhPl
	 IBOSy9zzRKmwzuovreCVfc5bgwXh4TxJTNmHa1pARLN68WSn3ahKPdCSsYamFCQxP1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj0QDuuO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="U/qL+afY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99957606A321
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 10:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99957606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj0QDuuO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U/qL+afY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juKb3274737
	for <linux-sunxi@lists.linux.dev>; Mon, 7 Dec 2026 10:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UM0/S4YQkN4FcxX7G6tuTFlC
	5zHTfD4429tPY5Djmlo=; b=jj0QDuuOEnqksI03+zp9ThMq+z1dqSMQOqY7Vx6m
	eOhFeto0lNbEoYFT6TKl1dbGve6QJhBdjDJxUTEBKr/q7/mDrZRFFyQzhef4Oj/3
	a0EkWxwWOfrSkX0hpHOT/QsTQftRZzkcy8rTkTksiAhMtoFPATIFtB1H66ATpESO
	FjJo0qeOkP9zFTzh5ZMqL/GdDwlx+wzVIgd2ReRElYCsQchjFfcmehefBfYppnAf
	oqTiAsp5iX0GpxPIcbVtm4gifgZ/kpyjahekCh3ZWe/JEk5z7CDtHAWzyhUGDbBZ
	baFZBusduqHWviaSa1rBEDS2Z3oJ0Kl9w55JYcFFsBwX/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y35w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 10:23:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so567041185a.0
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 02:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638980; x=1797243780; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
        b=U/qL+afYZPqxakNBnUGStRrPSGnQZtFpNC07cED/TLyLQjXcqKT09pff4ggxzuBhiY
         pYrN5JFUCe0CSluWfHVV7lv6iDeTwuBL81Ak+IDFMCyDDTUAi9yBctlMsEcdfH1TSHKk
         4hu4L5zi+nP8lLa7shQHeEZcD6U2jsgnD+aFE0blpIT+kHAxr42BRGL96AdkcAdYSYyP
         wuhiuhSQrCMdQsYnwHAuUHOhIwD5j4BW2Wl0wcZnylSiZES5rGWn2sJxQKJqOILo0+YC
         ce+oRI7r7FlGZjf43BiNgyKRtk4O+hNcbctIQiswDQaVyJzcGrVTFqAUz9V8Jf3n/8Dd
         KFwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638980; x=1797243780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
        b=fDDxj3W/3cDO+G7HG1uaTL4tfHHggc+UrL2CVsU5Q3soBxPA7UX/QJirZDOBHAf4vj
         0NZ9XlaQbyW5nuXOceI5u/GUPvtB8N9TirhZllc/nJVve7mgprDSG1Bq8oF0Qc5MP5XB
         hGRwip4FkHnLJR12mwVxOJX2wi3PsN9qtNoM2U+b48y5KdEEEmCVnCL5KJDsdWn9qjIp
         N0bFp1pv7IQmnm3V7cfY0ryzfRCaKu6aFDHXDW/duG+v5rHid0FY3iG8awAnPczFt+ik
         Z/uoiwPq0yVoqniwFOa87PmOyhVeQs5jt1NeJf58NTFAT/OwzCVmq+Uv0MMYo2dXaQ+f
         VcWA==
X-Forwarded-Encrypted: i=1; AL+hErE/5/CcjQLECTfhE7v2X8ncn0fKdoMoG1kYkq8pEOW4qRjuBVnFpzZGAQ1axD5OHUUC/De5k02DlCR8EQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+AygkWWAg6aTkY4j/QJWqkRz8ooPj+i0BriCddtwBk7oK8VJ07
	9AxTJGaW+e1f5u+7qMDMxCIavva2Z5V5AudcFpA95pLP0EHBaGCeWuppXCNBy5WxJPHC7DYdbrE
	9F07mRYICkyyQtNLOuHf9A91drUfAsvqsJxPkiJKLCi4g6QbsOMFBxryN8NiqjbKMfw==
X-Gm-Gg: AZFdTZddajBPBDXYM2OOgERPGKIqcjs63tOrTIlfQRV3c0B8QYs/pH2rWd6Lu2oKhz5
	XEaX0AwU9q1ABV7D+IEnNn3IhJbLPt6t4z4QEE+wIHuTAxO/8FabLZGdgMlyR2ibupoTkRdbegr
	UaA6ZdKULBWdM4FG7MhOpL2GntlamHroQrAEok5S11sm9pT4yJtX4hbgbeD/BbP4yvOYqaPe95Z
	sxnMRouWY0hBnOGCeAE/hIdyXuyCC/CMUFkoZYAwYWqEBmcA0T0KOORKdB+47/t4fgGWGRwyfBf
	9x8SBo9Ty7Oe3F0PiO6ux1GY/xomEVC0dg8gKivziEOmmsIqu7Vkkw2U/Qn3l1mfHschPl5GBgQ
	7BpGwwZdJCJWe38NReBx9cLkJ5sahfwK0i2AE8APqn2hFLbOXzRKMcp/kILNimQ==
X-Received: by 2002:a05:620a:439f:b0:949:735c:90c4 with SMTP id af79cd13be357-94a82f1e4a4mr1213337185a.70.1796638979591;
        Mon, 07 Dec 2026 02:22:59 -0800 (PST)
X-Received: by 2002:a05:620a:439f:b0:949:735c:90c4 with SMTP id af79cd13be357-94a82f1e4a4mr1213335485a.70.1796638978980;
        Mon, 07 Dec 2026 02:22:58 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm387388695e9.8.2026.12.07.02.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:22:58 -0800 (PST)
Date: Mon, 7 Dec 2026 11:22:57 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Message-ID: <axaJAfjiqRJKK8hC@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <179663810544.3307.1480841670894854221@kernel.org>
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
	protocol="application/pgp-signature"; boundary="Ol4PZE1O+56Z0l1u"
Content-Disposition: inline
In-Reply-To: <179663810544.3307.1480841670894854221@kernel.org>
X-Proofpoint-ORIG-GUID: LGR7JpkGSPdBrFnHxBPD8967J6Fo0PUa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX3fzuwyo0U4vZ
 r7LLmzPZd0PeWXG+zSE206g+dyPB6k32hkIavjMKizXpCzNk5y9rIDzc7CD5kgOOSk5TQGLVO4W
 xQdXladPQYQ+BVnC9LM/NMES0canq3E=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168904 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=qrUbf62uGwr0a3GrUssA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: LGR7JpkGSPdBrFnHxBPD8967J6Fo0PUa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX3jqL3B4STeGp
 v6FfFV8YITRRs/Ts9yVpGdlz2htKLEQB7cu8BMqFXVlZsILt5rmooEe0Y1kWX5EhjHZKTAuPz0M
 h86vr51wmTPoRtUcaKx0VxSHW4AN4BrSE58x63xhCvnNFoZ2b5AzvDGCVGGk0kCqultBQnZ1G0m
 31+srhlXJur9p3SN+KLlcEnl+paNUZ+iohWdRS+qIZcBEcw8+zyxCNXKU2XgufGSNrg4Ockda9L
 w7zqGKMlKxO1vo2fNB0G+ipTWPs5qE+epLpcel/HFuj86NX4tZpUp1Od8svBViHi16tm/rH0Cf2
 LsFma3EZBYci1IFVgXIUzE9SDaTVVnkSX0S5+iWHCVDOxyR7T3CVqyaJMnkSYoPLQEY9REzQneB
 SmPJbnpb+otihDkbDXtDdPAMmneWtUxN2sQwOy9ps80WAmGRjJd7e/dqxgdo48C80oNMxOUmobh
 WNjYWqK7H95FWQwOrhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030

--Ol4PZE1O+56Z0l1u
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

These issues are reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

These are real issues reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this series on a Qualcomm rb3-gen2 board.

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--Ol4PZE1O+56Z0l1u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxaJAQAKCRA6cBh0uS2t
rMukAP9dUNGb1h2aG1wxyfZm8LvKqVdNtalwjKCt1KmL9gDlQgEA7plDzpAzBEO8
LO67U97mNFaDsUlcYM82PsrZkWHK0gk=
=1sWG
-----END PGP SIGNATURE-----

--Ol4PZE1O+56Z0l1u--
