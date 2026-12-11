Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998693;
	b=Ohfg0U+Kgg4qCYqKkXxKv4foTrx/09zHSxZy3njYqHByWtCTZApzfrSugw00qxxLKL+X
	 YLFFRIcc5+djraz/OZF+3gugPmCooDHznbomvPhfrGin53T1BF8Wp5co8JNxEsmiCsgtu
	 yAxro31apEoo+lrb9hB+maCtOgD/LQ+NPRKFsHergKrk0is9fbstz7lOMEnJjnZuX2rH2
	 yJ0gGW9hhUvXVX5cjEX+7k0JfMS+fYJU6L/eE9UQVC3Nh35VxLCjcmyzHyr8zlMB/eC4F
	 Po1e4UgItDQyJQybSAJ2OViYmkyXCKaJzheXB2A3GpYxnoWQNa7iA56hpSqq1SAqGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TXcwgXvPBDMCrP09szhm738vtclNX++2E0CbsWB2lic=;
	b=q8K8Almv8re0jpa69OGos+t44DfMRWaaQmAWAjqKb3zXd91e3AFPLaJ2Ekn6qO24lirB
	 1bHE6/Hff7bel1MR2b5N+KRnBiVq8Zu6gww0t8wdbMP23Db+0SpcxCQ0lAMvUiHW+T4Qu
	 iEhpyL9wvTYmtc6//cz8lEHm9zlEZjP1VJfhsxZvbQNN8ERosF/0fiW6CjGNPz+yHBG0w
	 ZkQPuEEwLQ/rfnsaOORDWSrot3wciBE0lk8GexUxTYXjHrZ13kDbBZU54nA4k5B+iIS8x
	 M1sVtrkm54nvZtorDdUcjCBw/Ve5996U/f7uLuBmssxfcOY6mR66Kh8latzBw4y0zvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFaMNmuD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jlkULWoQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29AA606A33A
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29AA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFaMNmuD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jlkULWoQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAmH074114
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TXcwgXvPBDMCrP09szhm738v
	tclNX++2E0CbsWB2lic=; b=UFaMNmuDXhqDfcQgTPO0a1QPEZcc/EQ5QJQESYhd
	Cvn+kSWLHnN9HToLqNu1pssftRXGA+HNPJyzelpbLYo6kCXPcLdp5EbAdRKxHVB8
	A6Pkxt5XV2dP00TnCG0FMzGIO49kJoUZo1kH8+yuuJihYqlge36bbePtan7i1rjy
	eRqyDE4EwZVZGetVlXeweR0/yJTNsPx0LCng9OinuhO47vT3BXJZYMb1QXOTii37
	76dR84Ub6c3kHovhMX+jfI2sQFT12lfvsFjH5nXIYF1+PSmHMbiMY5Wmo6NYibSw
	2495sbBxiPbeE9sztvqDi2OWMFqU3coIA2oduv8EO74CWA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91m7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:18:11 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so912968137.2
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 06:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998691; x=1797603491; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TXcwgXvPBDMCrP09szhm738vtclNX++2E0CbsWB2lic=;
        b=jlkULWoQds93VjYivqwClwRaTtYWgbNwnvZGjxAUpUQ+g6UHYoOQ/yPOaCCXXn1GRK
         FX04i6dEwm7gmIDO088HTsO8aNbAlQdiSWS/Mv2bZSJc6NPRg59yIH8ozH2MXTX6uysk
         cMUQ/6bVPq3gaaGgkybRW4O5Mf5RUBP8O37JwhPhQcGKeJx6GhKyLqqc2p/Ij+0DRgmW
         USIlEXL3+RIbkWdg2mZ3Lhdf97CktdVPU5Z1UIACjSe57RK6vIg477z7o+N8sInHhaex
         /GO7Dis3yYd1Xi4AVx2EVURWoQdL6XxfSiZc4ENHmE63FTv6Ssxbkwjg2o/FLTY8NjVn
         grWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998691; x=1797603491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TXcwgXvPBDMCrP09szhm738vtclNX++2E0CbsWB2lic=;
        b=xjXAKyh98rJITEsw+CCF1TLTMqOp/w2lmGR6syHCXJEg0kpnxXqeTXPfm9h7DUOhO8
         254qgACqR6rWjTAOXjniVMbP8JOPvd11+G0MNADUddssDTi6xaaKzi03aze/JFQkReLB
         aTh+UoP7JMnON6AvdyoIPbZafwXlZXh/HDAnm0KJF62htHIGnsPEaKhY5QmENTgIukit
         4cKSbPGiX2cXGdxUwPW6Xz8hopHA6AdY/d0Dp57N+G0SCno04wwK8m6QzkXVIEhHOaN/
         ou2mqCoFOEXpGpFxy1O61kCy6+6f2QHWhnSTKcKRHfBMXdjuLE23tcYyhXjc+KrU9+7D
         /5EQ==
X-Gm-Message-State: AB4q+uEQKsrvE7t5hpqKmKsXycd3cj2Zc5rAhfx5QY4HU11or/b8HbPz
	oz/ybnKOEoDxRJH7b6OmVz2Hx130lnH8BOMWBYqXEqRHJtuvWqdH2cIU/rB+DV47bA4yXyVS8xK
	SbH8bnHhE/O6Vw7nWuuuoEl0R9NWaRUkBhsq956kpsdTxXQegoeNeUQKpU6L8LmkbY/3hiijc9Q
	==
X-Gm-Gg: AZFdTZetN8UA9LCq05+VEg/5MPzXLTPbqAGsbcWfnBFr7PogpOEZC/roap4JTG0JaFg
	gCHUQFxtI6c2qs/Xk9NiUjR/0y3+4h33o89mg8LP16FEt5yohF4gdXKUtM+LlpDFr3cu2apVOI9
	Tc4G3QTg1OsILp1mF2SzfwQigonZINaUeHQUriq72u0g38ovt1ghsl/S7rXoO6OahNw5Vt7yP24
	bDqvMqq3XCFhbfLQsaQ+U5WJ8r4pK9f6e+dCzZdyPmX5h6pYodBTsUbnp7gIDHhTf4gyiD0gCxu
	k0sAll2LpF9lgU7l4ZLQF5E+CRpWa4OfZnCJmH/uwgsLoAJiXggxLgZK+ODCMp7rC7xf56m4Z6C
	Vs5F8Lx7XR00gj2pBd3ufDvZ5Kfj6yHP9Qm+QiWPZ8+xOklahV8j5tHXe4OUWxEI=
X-Received: by 2002:a05:6102:32cf:b0:7cc:56a:58e5 with SMTP id ada2fe7eead31-7db73372922mr2206444137.37.1796998690913;
        Fri, 11 Dec 2026 06:18:10 -0800 (PST)
X-Received: by 2002:a05:6102:32cf:b0:7cc:56a:58e5 with SMTP id ada2fe7eead31-7db73372922mr2206417137.37.1796998690212;
        Fri, 11 Dec 2026 06:18:10 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm54612415e9.2.2026.12.11.06.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:09 -0800 (PST)
Date: Fri, 11 Dec 2026 15:18:08 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axwGIPl6pr8kFJfg@lore-desk>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
 <sashiko-outbox-263230@kernel.org>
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
	protocol="application/pgp-signature"; boundary="bbVU9pzaDXuNT2wb"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-263230@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX9Ce5NSSOieIg
 ZyHK04TBurzclkS+OiMz0hOBCndkx8kNOXOcx+SQaZOC+rUuAV3pLeun1Y8sy/eKAJ7U8HHqJWx
 xb3a38rFDTVWY86TJIwFKZWwmNa5bYg=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0623 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=i2VhdO9IDa8SQ6OcxVwA:9 a=wPNLvfGTeEIA:10
 a=vM6nj-QCJxSG29VFr48A:9 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: uRE6Q_k4AMl9cgtt9PD0yHmpNHqRv7_f
X-Proofpoint-ORIG-GUID: uRE6Q_k4AMl9cgtt9PD0yHmpNHqRv7_f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXw6lXgZ+BRJTL
 gLy+ljNpoo/cJt6yd1i5p5P7HnM00FZKU582wZ+nbodaeSXX6R5HKzDITx7EM26RttRurqonjAs
 tS86aM8L9apmc4RVJfPz4+LPR3QsBIFlTvejsk50laoJLuDJQAEmaNVyQV5k4HkdQR71LujKHIz
 ic4iQRF077brp05oYye2AxGeyOVOZltEaAVZYy/KsDsazh63hPWz/fYjW/s4XUbKJLoZAhwpfic
 DIhmqyRkVEOlQkFmlof2lB7/dUECsq/2hyoP0zB888cm6YTJUoTnYodv75JabmvpZMAki2Jq/Z+
 PI6dyT0iU4wi3WElk9xDKMlZhusE+r8ZzHjEjfveQ72gfRUgsgHfwcXi/mE+3APr1JAKL3UWnrn
 oera2fnjUEsKbVn00kr7E4ImQJhu28A4HoUAR7sTNH4O75dyp74p9/zTX0NjOwoTTPmmidSXibW
 7SgQS+s0rKSC/wqzhoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

--bbVU9pzaDXuNT2wb
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: stmmac: race between stmmac_set_rx_mode_async() and
>   stmmac_suspend()
> --
>=20
> commit 093a4db61e277d9818a81927224d58de8c31ac13
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> net: stmmac: implement ndo_set_rx_mode_async callback
>=20
> This commit switches stmmac from ndo_set_rx_mode() to
> ndo_set_rx_mode_async() so the driver can block PHY RXC clock-stop around
> filter updates, and exports netif_rx_mode_sync() for the stmmac selftests.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..e9eda9235b241 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -6329,23 +6329,30 @@ static void stmmac_tx_timeout(struct net_device=
 *dev, unsigned int txqueue)
> >  	stmmac_global_err(priv);
> >  }
> > =20
> > -/**
> > - *  stmmac_set_rx_mode - entry point for multicast addressing
> > - *  @dev : pointer to the device structure
> > - *  Description:
> > - *  This function is a driver entry point which gets called by the ker=
nel
> > - *  whenever multicast addresses must be enabled/disabled.
> > - *  Return value:
> > - *  void.
> > - *
> > - *  FIXME: This may need RXC to be running, but it may be called with =
BH
> > - *  disabled, which means we can't call phylink_rx_clk_stop*().
> > - */
> > +static int stmmac_set_rx_mode_async(struct net_device *dev,
> > +				    struct netdev_hw_addr_list *uc,
> > +				    struct netdev_hw_addr_list *mc)
> > +{
> > +	struct stmmac_priv *priv =3D netdev_priv(dev);
> > +
> > +	phylink_rx_clk_stop_block(priv->phylink);
> > +	stmmac_set_filter(priv, priv->hw, dev, uc, mc);
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> > +
> > +	return 0;
> > +}
>=20
> [Severity: Medium]
> Can stmmac_set_rx_mode_async() race with stmmac_suspend() and access the =
MAC
> and MDIO bus after suspend has torn down the hardware?
>=20
> netdev_work runs on the unfreezable system_wq under rtnl_lock(), and
> stmmac_set_rx_mode_async() does not take priv->lock.  stmmac_suspend() ho=
lds
> only priv->lock while detaching the netdev, powering down SerDes, disabli=
ng
> the MAC (or entering PMT), and selecting sleep pinctrl state, acquiring
> rtnl_lock() only afterwards for phylink_suspend().
>=20
> CPU0 (kworker)                        CPU1 (suspend)
> netdev_work_proc()
>   rtnl_lock()
>   netif_device_present() -> true
>   stmmac_set_rx_mode_async()
>     phylink_rx_clk_stop_block()
>       /* sleeps in MDIO */
>                                       stmmac_suspend()
>                                         mutex_lock(&priv->lock)
>                                         netif_device_detach()
>                                         stmmac_legacy_serdes_power_down()
>                                         stmmac_mac_set(..., false)
>                                         pinctrl_pm_select_sleep_state()
>                                         mutex_unlock(&priv->lock)
>                                         rtnl_lock()  /* blocks */
>     stmmac_set_filter()  <-- MAC disabled / sleep pinctrl
>     phylink_rx_clk_stop_unblock()  <-- MDIO in sleep state
>=20
> When stmmac_set_rx_mode_async() resumes, phylink_rx_clk_stop_unblock() is=
sues
> MDIO transactions while the pins are in sleep state, which can fail and l=
eave
> the PHY EEE RXC clock-stop state out of sync with phylink's
> mac_rx_clk_stop_blocked counter.  stmmac_set_filter() also writes MAC fil=
ter
> registers after SerDes and MAC power-down (and on DWMAC100 races a
> read-modify-write of MAC_CONTROL against stmmac_mac_set()).
>=20
> Holding rtnl_lock() across the hardware teardown in stmmac_suspend(), as
> stmmac_resume() already does, would serialize it with netdev_work_proc().

ack, I will fix it in v3.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261210-stmmac-rxc-=
clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com?part=3D1

--bbVU9pzaDXuNT2wb
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxwGIAAKCRA6cBh0uS2t
rEq8AP4qiE+T/5lm9VGdfjiLBzqCbDM9TWmKvM3EaUclC8fE3wEA4sdW3EbNWtFz
VnePhWoUZn6XtH/i//9dKflHSpm7ZA4=
=TVGz
-----END PGP SIGNATURE-----

--bbVU9pzaDXuNT2wb--
