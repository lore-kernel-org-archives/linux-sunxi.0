Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430956;
	b=32dPeV3fSzqoFpWuSnJFu5rfgyXNum9zsRhPe6q07yIqqgz6MnBXqDS5KtyEvVWhycYn
	 PesY83xMisq5dqLch8+X0uCFJyYOH1sJoOWLOjzlmRH6pshj60JmitQbkUhxaOq4FESxH
	 HWdyvBLO7JbgxTHcfE9JPaA9j9pYmZ3H5SX8TB3Yzn4J2u6ynFeh9NoBQWW5zFXBpEDQM
	 gir/ql/1jLi/6bSiObqmk5Xpreeaqpu+ForfkUiQnZzVSptv67/FyApbuI8armrLFdybZ
	 RYoXnlfn/TxSiXCn7oiDC99Jt0ZHCOGEtAus1r/ruAapOLDcfPQRb4KgwOXpHjTGXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4xhimgnmVXc/P6V5kpt3WUCfvlQgAdEpNvl+l1ukNqs=;
	b=IORI1mYGkxgSGmolWecYoKYMuKQReRvgXjHlHRRt1QTVyyNsEnh9Cqst/njk9AwVMxQN
	 Z8+NvMWv5SrWiiS2wjX/WDdKB0et/LAew3zMXwWV3C2q5jhLXui9msnqGyMjLTGEAqsus
	 G5UAMW/TcF5Tj9BMENmZwWAe9S7BFYI6rrS8mmrro3UdxwtY8caxigJoGQaQgVV6smIep
	 +DdNaim4l8+wKWXOlfxjGeIUXHTNFrz/7AmSu2c31VsS8KzfLvVbS5nB50pFi3X7UkWkc
	 t3i+r7WU8ReAeapCLGIBILSksSxgsQFTORY0gUsbrbtoAQODaOLoUNjzX50uvE5BJDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8HnnUgE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfphosyN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3243606A326
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3243606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8HnnUgE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfphosyN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBawkC102089
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4xhimgnmVXc/P6V5kpt3WUCf
	vlQgAdEpNvl+l1ukNqs=; b=K8HnnUgECrXwRFJqMpKDKALDWTXevQss9MasZak+
	JKDGpfB/TNeAgOaUs9XKrH/3FWMKlIDIO9J4jpw2wuCLWetwahbisukAHmHqMS7c
	l7ZW58A37DmHgY/u0Z0ldEeHAR15BmCL38Th3YRAV8HPS6zuOPYDfCHhyu5yvTJs
	Sb5CucMujfSrRB17rToIAJAx/g6624Qw/FonCa/W+5orIYtpjz2fO1gYyBszi7qY
	vghfluzW5pVFMWXTQZ6VCdUtUk51IjHQVBdTo0vr6sOXcXHbml5Khb52h8giloOj
	oz0943AP+VqwGt1uBNlYRnKy+NUgD11Xy7ZOPEDUlTEUdQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrsn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 14:22:35 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso269102137.3
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 06:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430954; x=1798035754; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4xhimgnmVXc/P6V5kpt3WUCfvlQgAdEpNvl+l1ukNqs=;
        b=SfphosyNgcc2APqBGjyNizviCdnvG+1bqunved84UGYWxYCRbtVtR23SudrnPQaYXk
         SB0kYwcwyFcr9FZQWu5hKGRaJhiNOayawn2Bs1903HZr/m0DDA8DFmmsw94cyXfizIa9
         +Fy3Vvz4kejmFTCKYeoIt4tXFsrXDph40IEq+pA9MKp/VeDgKGq/AnjKnbBhbDhDp2pH
         TYTAMaCl/TL6kP2RDkKAQEipa7B7ahKaG5BUVrxSEUI9T2Ga2EFDZrQ1XPBc60L+xykp
         46ejE9VyYIBtf+4FNKFv7LAkqPyYTPnWHWrFVtuOqCakTjgvY6qkae5AmIjXgLNetQ7F
         5+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430954; x=1798035754;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xhimgnmVXc/P6V5kpt3WUCfvlQgAdEpNvl+l1ukNqs=;
        b=jEsg9/B3PSimNnCEYUpdiIkIopjVPEc6eM2mHKSoJWG05sWKymajd2XedTX1pUCDp+
         1nApxT16eGDS4H18Rp+dtz/U/ZE5mCOubXZNeUBwUv/o/brgKFKCkvqjN9ztyvA8dYqo
         rGlEywIxguo47+p07avBlt+nOvPHqHgwJE7PBU9PjTVJXEXJqL7G2Jgh6z+RTZcKxbTA
         2mVFMh7zGuPlWb//KK3UdTsCY+kQ56HCtFsg5q5JLioUHzXWNapW+cqqkry8J9Yi9JMO
         I7TMX94/08x2uQUuwW4x8AqVsN98UGo8Y9rZL2zrbJf6S+hrh3x9urLwWhFjSrqr2IGj
         eHlQ==
X-Gm-Message-State: AB4q+uEXNF+5itCWMI1aZ+RpGVCoWXMDWG/MYAOk+ku24VxK4q+K1NXt
	fC8PWjF99vRuCbO/7hbvzNINFGoW4+0H587pJIMm2GeqvpRX+saaxAMJDrOvC9fqPw5RYHjJ0Ny
	AtMoV6GbmzpcPA+FyJi93xMVCizgUZieK8X2JjE5gUWyceXAAZB+5y6VULOEuIKWbkw==
X-Gm-Gg: AZFdTZcCpW4FweUbLMIuN+Qu80aP204BTzHvT645Klb1DY4OYOmDe8AjzBi2xxMmgZH
	UucPyEHDyMimluOLUKAU1vh6mumbCZTo+1utnawvJTwE+T+YfADG0SkY9UnbZRObsdVpLvjZqBx
	hdeAiKgFCK3iKoKk8mvySrmqCwKhPqSSSymblI5MbLTuuN7lWk0I0UhSCxrk+tX5chYdmeZHJJr
	t2KIQhUaEj5ZWcx8YXzF1Orh3Ct+6F3e2IyA3ssCMYDFlu/QmjYU63+mtYxV//wSLNK+3h5/2Wp
	NXFNR+E0HpAWP0exuAfzrc3Gm7af6UOd35jiaYHtGo9FgFEH1fXCqMOci2PwtvkMqVl8TFBOwrD
	jYt50Ijfho1dwkSu9vKOCzzQxHoj3PaNwPmcWmIr1E0/tPTQAeRS0pWcEk0gWh5nqhz+6wmprvY
	Y=
X-Received: by 2002:a05:6102:8492:20b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7dbd02f2ce0mr928484137.6.1797430954057;
        Wed, 16 Dec 2026 06:22:34 -0800 (PST)
X-Received: by 2002:a05:6102:8492:20b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7dbd02f2ce0mr928455137.6.1797430953453;
        Wed, 16 Dec 2026 06:22:33 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm308898145e9.4.2026.12.16.06.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:22:32 -0800 (PST)
Date: Wed, 16 Dec 2026 15:22:31 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v3 3/3] net: stmmac: keep RXC running while
 accessing VLAN registers
Message-ID: <ayKep3HbFS-o5zVy@lore-desk>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
 <sashiko-outbox-272787@kernel.org>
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
	protocol="application/pgp-signature"; boundary="Ey9nzo5rM/B1P7b+"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-272787@kernel.org>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b229eab cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=DxBS9o9eeUso3f8Qh0kA:9 a=wPNLvfGTeEIA:10
 a=p7cP5u95waP4cGytxD8A:9 a=-aSRE8QhW-JAV6biHavz:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: crvEHxT8Lv6aSBLneBYVx63s7ekfbBb9
X-Proofpoint-ORIG-GUID: crvEHxT8Lv6aSBLneBYVx63s7ekfbBb9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX5Onwauefwaa7
 1/VsqtMLbk1DOj4ip09dgejUi1FqSbZZo/NDJzZ2dAD7C+8UJHalf6H7754KSb4EmtlAGU1qmka
 rgKvESZAQgF7iojECDBq4ifrylL3czPrtOywGutH7CkBfXgt+t4GPJ+S2IVX5UL2DGkA8uPVkg5
 R0s/zSnPj9NECPqliXgwtJgi147ZhRloxwC+nmU/7KDt3C+ZxYaNYwwydpUI+uihkCvFnvDIKvN
 jgdmPrf0mAkyXtNGHhtMw7IEJ+cvDjXbRy3Wx+Eehr/CZa9SXnjkN4wSarr38aI+rn8JIhq/hKN
 U0THKjHyNBI4na5ZJR5jOi6g3dZ0nKMsHRE7D1VUcqP+KXy9KzpFYHqk2z2kRlWsfOeZtl0/5oO
 qdWUJ/rWihfzuAIPq5tzEjVBimgp0ACe3rMF6MgN8zmfxeaTxgAPhhQl+KamwnCXJJ5QWxJiHxA
 lYS5JAWSWDajj1GSDpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXzgArX8mGA9UJ
 QqRSDn+L/M3kt3cl5lfllF9lE/dR0ven1ys7Lx9ZcCi9oCrj/Q+5ipvMXVSqxnQ8V/hwxKjojEp
 EUeDafwW81w0fLatUMd088JSG51C8lY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

--Ey9nzo5rM/B1P7b+
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 16, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: stmmac: stmmac_hw_setup() returns stale non-zero ret on
>   success
> --
>=20
> commit 9a8a594b18f463188717b0685df32087703c955e
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: keep RXC running while accessing VLAN registers
>=20
> This commit keeps the PHY receive clock running across the entire
> stmmac_hw_setup() path and around the VLAN filter add, kill, and restore
> callbacks.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 38d34d6d47d87..951ff618d1a90 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -3862,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *d=
ev)
> > =20
> >  	/* Start the ball rolling... */
> >  	stmmac_start_all_dma(priv);
> > -
> > -	phylink_rx_clk_stop_block(priv->phylink);
> >  	stmmac_set_hw_vlan_mode(priv, priv->hw);
> > +clk_unblock:
> >  	phylink_rx_clk_stop_unblock(priv->phylink);
> > =20
> > -	return 0;
> > +	return ret;
> >  }
>=20
> [Severity: Low]
> Can stmmac_hw_setup() now return 1 instead of 0 on success?
>=20
> Earlier in stmmac_hw_setup(), ret is overwritten by
> stmmac_rx_ipc(priv, priv->hw), which returns 1 when RX IPC checksum offlo=
ad
> is enabled (for example in dwmac4_rx_ipc_enable()), and ret is never reset
> to 0 before reaching clk_unblock.
>=20
> Current callers (__stmmac_open() and stmmac_resume()) check ret < 0 so th=
is
> is masked today, but it breaks the 0-on-success return contract for any
> caller checking if (ret).  Setting ret =3D 0 before clk_unblock or using a
> separate variable for stmmac_rx_ipc() would preserve the 0 return value.

I do not think this is a real issue since, as pointed out by sashiko,
__stmmac_open() and stmmac_resume() just assume negative error values from
stmmac_hw_setup().

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261215-stmmac-rxc-=
clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com?part=3D3

--Ey9nzo5rM/B1P7b+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKepwAKCRA6cBh0uS2t
rP/EAQDZwc61s3bUEAcjfDqATKhEacYCkHbSGHUXXhxHylkozgD9EK931v66e8u0
jW3rrzG5nhshAWN4QioPBXQLrNITEQc=
=0vC7
-----END PGP SIGNATURE-----

--Ey9nzo5rM/B1P7b+--
