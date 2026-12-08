Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729573;
	b=lmnkXGTY0rK4bumzyoMge5hy5wjUjbXgkDogxp17pLdzO6pnJSx/QC70/2tTUULO65PI
	 GYUyH4Sx0GsVPmx/YxkglcNtJ87DCwlOlkr8ul4rU337RDDOHJGod9CZ3uZlMbrV1/52U
	 eWGxl8M9PdKf6ytFIIHktny7qsKmf8WAYR6DZNpSARSYWi5aumWXMLCrG590l9CDszLIB
	 BT2MqXtRMOiayNxdO4vTUB7lMqxxc4eiQy3a5o2P/twE+y+DKguQznwl7FxjewjCkN7YP
	 A9MRKTbcojiSAditevLjTiIKGES8XqS+9MSQ1Tb4zu+fLdcHqzCOn7HFYtGNYYVynww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=btoRlrEUPjrdEPhxFGCT6t9zFUQscPedsVSVcRNcFAw=;
	b=FgE7iwBpA7W6QvmHZTk1qzv5OP7w78hItdZVsudSMGwe+YkpESP2sNpye2oxhGvR36CQ
	 TOw+xkoRgM1HXXZ0XA8a60rB6UEk3LH826MKxpCAZfYpHFTFeEKNlSdBWsDBgv9lK1zMf
	 P7mMK/Cx2lN2e1sKX8Mnb0UedzQpQ6XJlcaAQUFTDrOYZHW2vSisxgrsIsL62dWDsQr/D
	 71FRfdvvJF2xFKo7uh72+r2O4rGYpgVtg/tbkldQVjz8JXiqpEZgOnAixTpdgI94Ebs+5
	 9RYkIlbAFKA4Xt88Ykv6EP/C5y3+cKk+KECHppci+HajmV6tq9X61Dm+suL86pEmwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEGtlnQ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPLrSVAZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FF8606A32F
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 11:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEGtlnQ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPLrSVAZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQVrm1986715
	for <linux-sunxi@lists.linux.dev>; Tue, 8 Dec 2026 11:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=btoRlrEUPjrdEPhxFGCT6t9z
	FUQscPedsVSVcRNcFAw=; b=BEGtlnQ1EZGXkwhcSKEuCT5jK9tHuuFtE1bNR8TY
	Ar2Yl5sg/7ewHuqMB8ndG47SauFBnoKg0EwKBBdxEHyL+befnfPLdE7SLD3nmJEa
	pCiipOOCZkacY/mIimyWbUK2MZyv8IlMdE25ZuleY0SY6pnQ42n/G7m3QzPdUK6t
	+FhC3m67cYl2qqvY3Aue68oo+yHmnYUPO656+Rc7PDL7mOqAU3PscHbuTsaj+dP7
	WCTHh9tu6QMhwyfiZDLc94SynPjnYRrpLlMosHzmPePM+gIxbRrfJRsBFuksZgmy
	b9gCz1JweuOPR0A02oOTo4+LO34F79IrrIiDRfRymH5Rtw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8v3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 11:32:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f033ea9894so663886e0c.0
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 03:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729571; x=1797334371; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btoRlrEUPjrdEPhxFGCT6t9zFUQscPedsVSVcRNcFAw=;
        b=VPLrSVAZjYFSNQUpWo3Iz32Gh/v5tf9+0UG2JlGybwxJqOW+00p43d90//ZypgWJAm
         v1pmYxTHxSsj/bshkxU+4ZI7bFG6OfTaFlvwzNyWJrtFdx6dsKX7+fz38n5fakDE7nAY
         kDcVvEjmCR+NlMoUFqa7z85u2V/dyj00hPgb8VbC1UOFnaeEK3QhD1Lv5bIoJ4Gtr1Jp
         mFYsOSHMkAtC7q3qjpNKzR2MG/7Ri1joi/jI5rOZv8r2ox9KUEgWrtiaRGDXOsSx/R9j
         E/YI3E/r4P8+xdCuLwK89pLGMruUDqPTZUGqudxtU5kUeHWsCfOAAK6FEBTgCCb5UdeG
         wz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729571; x=1797334371;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btoRlrEUPjrdEPhxFGCT6t9zFUQscPedsVSVcRNcFAw=;
        b=0hPOuRfeRUkodLQEH8Ftgyl+fNNbmGc5l8q5RRQVTvuesRpTW7ZX+gK3LLyl/DmxEd
         7jKxrBqMo7FNCHha+xK5U/XzbHCRVCw1uFGnLkgHjsMX+TWLlMAFGBNeghdWobbeM+uD
         Be5zJw/5eNgfNTNbxXwA+BqEDTp0jEU8qb1W+x3opHkTHgSlFYlZ+JwmrsabX5lNhIUh
         WeKyFalYciUS4x6lZLqykc+Q5cBqHe+8lb8Np5vI7t+ZSDgevtxQh3dVX9IFnDQClPVw
         jAKrbt1gb8U/AcKwZaHlV4x9ARgyD7ehjDDwVCZEmMOcrSV933F1wdGxFN5wljiKgmn7
         Z24Q==
X-Gm-Message-State: AB4q+uEavJ0zhSjuRYVppU6xH639f5BCyKVo5GsuLKDuwgAIePEAPEkn
	6eMtSfeFu62ok3F5jDZbAC6cYTOw0naDFCwSDPqs3te0FPLnPU91J5aGL0WvinmhlBOsZqubhg6
	BSrmelJSDMxUVpcx85LTL6jEbS1Soj/PHR5yv8D3jsSG//7p+mT4OoePR2k1gFAy6iZ3Tcnt+kw
	==
X-Gm-Gg: AZFdTZcTCbKfWr+4DcyB0ZmhaR/iRvwlG5i2r252uKenYACQr+D4xQlnjFKjqVvlO7I
	0aprazYXc/WhGlAflzjV3TK3vMxOUSX/MjtqamK52nOad1joVsn6564e4r12Sbw8nnMWJTRh/FZ
	pJn7ES2bhkmIWOYYz/Rara1pQAX2QoxwzlQNdr6ZskCLvRqlLcqirYWrhwrj4uihdxYugQ+jcfP
	fFLAhU/7NVByGEJo59Ek7VzSBzf9R8mEjCSrQW1z8f2zoT88Wy43ZSrHouThqHBACkZVnuhmdxe
	LR8f/YOmXd0qdq2DwolWrYTGu7vJw2+Osxuox3PwrkdR1V6U8Nem2lTqs52F87Tra/7KnjDWaM3
	7DaPXomn6KDwIkez0VLb46bsdLagU62/MdZ5Iks0Gva/sqnPkD4SCnP1gmuc7JA==
X-Received: by 2002:a05:6102:1a1a:b0:7d2:cdd6:6c8 with SMTP id ada2fe7eead31-7daec7ad05fmr8703642137.21.1796729570948;
        Tue, 08 Dec 2026 03:32:50 -0800 (PST)
X-Received: by 2002:a05:6102:1a1a:b0:7d2:cdd6:6c8 with SMTP id ada2fe7eead31-7daec7ad05fmr8703626137.21.1796729570411;
        Tue, 08 Dec 2026 03:32:50 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm30045859f8f.20.2026.12.08.03.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:32:49 -0800 (PST)
Date: Tue, 8 Dec 2026 12:32:48 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axfq4LKuIs3lH78r@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <sashiko-outbox-256133@kernel.org>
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
	protocol="application/pgp-signature"; boundary="G9nNl9J6nfBzceoU"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256133@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfXx3ZILNGJeiID
 BqNgEB5mEubQNJvwHfH9kOIXchgl/jvu4LWAkW2NF76ilWtnfygJXevNl00w7b67xlTBdnnGcnL
 egpmjVFSH2nXFKK4igHzMkXZomOzDR8=
X-Proofpoint-GUID: TW374NzMn47bAAJLkp3wtUs9erw-gvpY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX22Fq7FHdiW+o
 b3i9FqeyOR2LuAOYzUQ51UxAhl3XA4lGjf/MWogmjjA1k0FwtmStBvMnaxuanpJMDz3eXd9BiFR
 QHjEiHuBIN2EqxDHZjW+zqZYfSG9swPcZbWZRT5KA+9/RlWYIVTRNMYC7p7QgoC9s8qdYwWLjyu
 TUkpi5KRjtrbkd/3zVOZSj8oLTuTKiDG2J2PA4EdmdUg5IR63U3TlRmkW9MtzQK9HSSHbloLa/2
 Dvwe8FCT0GdqzS5m55QYUk0jtirMqKhq2LUue7cOA8QAe66d84iZs8ZpruTnM5ubfAeSEws289I
 9DpQl3y4GAPndZD8MrfxNVgR93TqBQoT6aLDkMnOyibND7QqC+7CQSpBT39gI7RYAd7gUfUmtBx
 AAphAvZWXZ8/Y0viFF7CnXxv/izbqKy/FiJG+I+FScURQdNO/4wF+T3P6CZHt80XPrcSHe4Ut/O
 lte4IRgLXMmQr36HIJw==
X-Proofpoint-ORIG-GUID: TW374NzMn47bAAJLkp3wtUs9erw-gvpY
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17eae4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=nH3rKLjyLFGBFKxreasA:9 a=wPNLvfGTeEIA:10
 a=vdOvJFfMYh9G1ts7fg0A:9 a=vmgOmaN-Xu0dpDh8OwbV:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

--G9nNl9J6nfBzceoU
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: stmmac: ndo_set_rx_mode_async breaks ethtool MAC filter
>   selftests
> - [Low] net: stmmac: inaccurate Fixes trailer citing commit 4218647d4556
> --
>=20
> commit d0485ef3e149aece51a222a79cb917aa9a28e305
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> > net: stmmac: implement ndo_set_rx_mode_async callback
> >
> > The DesignWare MAC requires the receive clock to be running when the MAC
> > address and multicast hash filter registers are written. When EEE LPI is
> > active the PHY may stop RXC, and a filter update issued while RXC is
> > stopped can be lost, leaving the hardware filter out of sync with the
> > software address lists.
> >
> > ndo_set_rx_mode() runs with bottom halves disabled, so it cannot use
> > phylink_rx_clk_stop_block() to keep RXC running across those register
> > writes (see the FIXME in stmmac_set_rx_mode()).
> >
> > Switch the driver to ndo_set_rx_mode_async(), which runs in process
> > context under RTNL. The callback blocks PHY RXC clock-stop while it
> > programs the filter. Pass the unicast/multicast snapshots supplied by t=
he
> > core through the mac set_filter op, so the implementations no longer wa=
lk
> > the live address lists without netif_addr_lock held.
> >
> > Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> > callers; it now takes netif_addr_lock_bh() while programming the filter
> > and blocks RXC clock-stop around it too.
> >
> > Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE suppo=
rt")
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> [Severity: Low]
> Is the Fixes tag citing 4218647d4556 ("net: stmmac: convert to phylink
> managed EEE support") accurate here?

ack, I will drop it in v2.

>=20
> That commit only migrated the existing phy_eee_rx_clock_stop() call to
> phylink_config.eee_rx_clk_stop_enable; PHY RXC clock-stop during LPI was
> already enabled since d765955d2ae0 ("stmmac: add the Energy Efficient
> Ethernet support").
>=20
> In addition, this patch depends on ndo_set_rx_mode_async from 3554b4345d85
> ("net: introduce ndo_set_rx_mode_async and netdev_rx_mode_work"), which is
> absent from older stable trees.  Dropping the Fixes tag would avoid queui=
ng
> broken automated stable backports.
>=20
> [ ... ]
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index b3524d46863da..3a00e4a01394f 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -7582,7 +7589,7 @@ static const struct net_device_ops stmmac_netdev_=
ops =3D {
> >  	.ndo_change_mtu =3D stmmac_change_mtu,
> >  	.ndo_fix_features =3D stmmac_fix_features,
> >  	.ndo_set_features =3D stmmac_set_features,
> > -	.ndo_set_rx_mode =3D stmmac_set_rx_mode,
> > +	.ndo_set_rx_mode_async =3D stmmac_set_rx_mode_async,
> >  	.ndo_tx_timeout =3D stmmac_tx_timeout,
> >  	.ndo_eth_ioctl =3D stmmac_ioctl,
> >  	.ndo_get_stats64 =3D stmmac_get_stats64,
>=20
> [Severity: Medium]
> Does switching to ndo_set_rx_mode_async break the ethtool MAC filter
> selftests?
>=20
> With ndo_set_rx_mode_async set, __dev_set_rx_mode() defers filter updates=
 to
> netdev_work instead of programming the hardware synchronously.  When runn=
ing
> ethtool -t, __dev_ethtool() holds rtnl_lock() across stmmac_selftest_run(=
),
> so netdev_work_proc() blocks on rtnl_lock() until the selftests return.
>=20
> Because stmmac_set_rx_mode_async() cannot run under rtnl_lock(),
> dev_mc_add() and dev_uc_add() in stmmac_test_hfilt(), stmmac_test_pfilt(),
> stmmac_test_mcfilt(), and stmmac_test_ucfilt() never reach the hardware
> before __stmmac_test_loopback() runs, so all four fail with -ETIMEDOUT.
>=20
> The cleanup deletions and dev_mc_add() in stmmac_test_flowctrl() are also
> deferred until rtnl_lock() is released.

ack, I will fix it in v2.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261207-stmmac-rxc-=
clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com?part=3D1

--G9nNl9J6nfBzceoU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxfq4AAKCRA6cBh0uS2t
rJjFAP4kow9iJ8kloPjCryUh0BFqoUez6MMpmNm8AC6c4FhfEAD+Nqalb2rlyplV
Xax58TKdXk75phBMWlVzsnraFoMLzg4=
=eGwf
-----END PGP SIGNATURE-----

--G9nNl9J6nfBzceoU--
