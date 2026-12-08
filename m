Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730725;
	b=0N3Pc4pk3AzLQanyBxTWOYh3ucv+UUBvs7tj2AEF/0WTEhNOiLl7i9cwgHpgHj/2SAgW
	 fRFy7xUjlJ39NGl/vocvxwoDvRuh0MEdxZkONvckvbogBzAxtXaNoevexRMnArurk+yih
	 /lW2F+wbG9b5BJTx7WyuP5VcO0b1b5Eqgj+KzyT7gXkcX3jU/OjZF4WksQc/JFpEocXGC
	 VxkcFE9NdPyxhfF3ry0SH6yr5Vu/qq1Wfjln5zFlS+x70KjIVDpkEOgG2xM3OJ8PGkL7T
	 YSFAwQ626CQh2lSwEfe8NpCaVPJ329CMOYRk8XZtD4/BmFdhgU20wWIubdyl492vVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WBsAkgNr6eySFfNzmQvcNZBob2V2D6bc/msNppfosN8=;
	b=KCCItTQZ7e/J1rRYeT8TVcL6/W3N4cwrtyo2NpQV7tSh+b2L5DxyZ0b59yBcLAe9iSbr
	 //1dN9cNoiNIAS9VpJPP1+Umg+y0/O2GcsfVh/TooHNeru28tyMoZsnJ39CzrdfGlpnCo
	 cFR+qkEffiMvHxesEiwdcqfhBGMyJUMmnoRPnz9yaJTka7IiI2QqArqBzJeI9St/FqH1t
	 vq5vUu52gE9bUajUP/o091ZN9P29b2Amd75k5DvpD90iLIqDo5v5TSo89OM/eqZd9hALw
	 Ulgi8pcRyjhuXiSS4vkMxSDEd7c1IursxBkjQE8acW6PFzuLgK0FKhN4NNuhbb98RBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jhiv2WK7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8pn79Ck;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D047F606A32D
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 11:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D047F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jhiv2WK7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8pn79Ck
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQYAC2202367
	for <linux-sunxi@lists.linux.dev>; Tue, 8 Dec 2026 11:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=WBsAkgNr6eySFfNzmQvcNZBo
	b2V2D6bc/msNppfosN8=; b=Jhiv2WK7KvS+2hDyasgLFLqiiYMdn06ePxoOtlyN
	bYXTpYZKT15/ZWU61XTqOFQR8lW7RLvJ4fN/wVWwLDwaBffvIJIsy9R8tRETp37y
	FZxCFflC5mwzi2jElR/kkRATgcrAqG7qqKPk1fUIRlnniVqaMV4EKGGDKTorlYkI
	jgfA3YpTIO/ciWbvS8dKHmQmyMuSVRA7PJ6lo6m7Rb20hs6d9Wtx6EVGNaETVnIE
	5ViahEX24kxY965fixxi+Gf1vCOoHyANMjiX6wbJE5tgq4rfsuy6ipZq2qKdhBj0
	zyu4YYGgVjCWHL5WJiwC6xldxTQeNiNGtCAwdVpTDaBWWg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3errpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 11:52:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so1267313185a.1
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 03:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730723; x=1797335523; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBsAkgNr6eySFfNzmQvcNZBob2V2D6bc/msNppfosN8=;
        b=D8pn79CkBgCCCpRStROi+UwuR8FT7PLd95Bf6Z7RqR/jUeXgRP2sLrPe6sSr9FBh9/
         YMWUuqAVgThXjFv1tdsDVgBVFdAZd/w5epbi6x8zrVvYgqr37ephTZ65J2frNyp9qhCV
         qUTJ9IgNCrgdvnCalD0rzLutS8O5X74IkZQLhoonbREFFMRzSE1mMUhKpQ4bJDv7b+Uy
         cQWPr5o/YAVuNiY44YCrO8yPAqnvNIx18IrS7MI9+us/jssWE9D+pr159WMhg9g4iMJQ
         hgXc4DVYxs2uZW4V2o/1BY/z3zKZ4Q2nDY+YytdPxkb3Mu7UAAJU6wcMflAvUAxZnZ79
         Jk8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730723; x=1797335523;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBsAkgNr6eySFfNzmQvcNZBob2V2D6bc/msNppfosN8=;
        b=r1CcjnyCN3e1sT4yeJZiBevHDTV+aLAvZhrAqblS53vQF1bkcm3h8JBbLopaz6M7NJ
         KsfdVollKr6FPAS//SdY00ctIwL9iQB7layi2T60kCKa3AJilddLZ1x4+SbS+5+cA1q4
         RvDZPcDk98OGzwKgF/T0+zuR298ZzJGa5GlE4HChklleCD8NPrxRNynDwyH4SFe9WMa8
         VIE5rTqkz6wtTOm3E6CzCdi1kcVsathiHvYVSDVlOj7+Y6zKGJAu8PHJl01/F8jWFN6g
         m1RILN7MLLfm/s7FixLiIXlcwn+3xfDPqzFNeZMyXtWngzG4X8Fuvft34Kv51MUegGOz
         8Wgw==
X-Gm-Message-State: APuU4Z+KSTIzwRHHuVuKO1KqUdASdhJ5ac8fWFa+OPu1B0lWFyYXnx4l
	jTE4UyTECZ/9iYhhUdojtqEAEYbNjqh6nkCztwhMoST7v3wVKACgmHstKjmbmQEV5QV54gtb00L
	vf1V1afPLaWuFnoSwV3pUmtHelmCpU+aCePNEWvTrH9GpcnpWil0AaBKcwAdyaQpyfg==
X-Gm-Gg: AZFdTZdehFuOYlkGZWbRM9GRbpxUF7O8fu1E69G5IwUvGxePMgA8Rror9Bo1sGt4l+L
	ZDhxAndOkgT1gCvN7lFw593pkjBTqwgkuI3x7TttVqn4SRzYkzfpPzzoLxbeefelvoD1OYPBBWP
	3of3TFACfu1J/Cm9Gx/Iphtgxyw0+OWUmwerbrmYSOEuNMeFH5z+cUSX8cIjVun00jMA/A4plML
	GjWhJgNPXlGvD5iaad0gYvm2fevcFFMlzDW/DI5igU02nbSDeA7RuZF8u96Tux1Ve4Y0DwEK6H2
	f7zN6nsI4fkeaxaYnTF0KsEku7lPr1zKcxm42jxjCrE4ZohiWGe7evZGyK7nxqoR2/R7YaJ2c1u
	4F93m09agQd4mtI4xsqdccTYlHRRUpLHyZ8D7ee6mraSydmame515FaD1Ft/bFQ==
X-Received: by 2002:a05:620a:170c:b0:93c:a468:2db1 with SMTP id af79cd13be357-94a82dfe10fmr2016898185a.58.1796730722466;
        Tue, 08 Dec 2026 03:52:02 -0800 (PST)
X-Received: by 2002:a05:620a:170c:b0:93c:a468:2db1 with SMTP id af79cd13be357-94a82dfe10fmr2016895485a.58.1796730721882;
        Tue, 08 Dec 2026 03:52:01 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bc9b05sm75349075e9.7.2026.12.08.03.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:52:00 -0800 (PST)
Date: Tue, 8 Dec 2026 12:51:59 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 2/2] net: stmmac: keep RXC running while
 accessing VLAN registers
Message-ID: <axfvXxSjVoWTMd2Z@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
 <sashiko-outbox-256134@kernel.org>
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
	protocol="application/pgp-signature"; boundary="gta6Z+v/F3r4z9aa"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256134@kernel.org>
X-Proofpoint-GUID: UCbIjhQLM0oaIeBZImvqtT2QQl-22DQk
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17ef63 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=MwvK5VerqNQi11TaGBwA:9 a=wPNLvfGTeEIA:10
 a=LmQ4yvepnA1xovydcZ8A:9 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX+4KTmUDrbHHA
 n9PurJh95TU8wZuCKu7Avxp+ljPAGUw3CsqTTXqef+gKk5zMwm4PrtwQM4j287vyiJJjVcakn3x
 Ttr5dc9QPnxtdMtchcpv+mc0jqQEiKw=
X-Proofpoint-ORIG-GUID: UCbIjhQLM0oaIeBZImvqtT2QQl-22DQk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX0y/PP/hdbH+I
 3Av+pML9RlvqwTgm+30udv+XbtSG7aYMDV820l6Jvon7cb4tczV0dKz1KbOLt+C1wunjW1NZ+WP
 55KHFMhBFnvLrxyvk2tdmOFEuH37NNnPQ+uZ8TgNp0e4M4E7ngD7i6kdXH0eU/UWn90JgeIxm0U
 A+jTrEBvF3rrW1islxXq9h1snhrvA6yHqBO2sbxsUEBNLVIzy0/ralV3aRUeMlhz/OoU3773Bgh
 QRuYqOWGDjjreWepkXxxNuvpEpMKrCLpnG1rJcE2V6efHQM0ZGvJrsCYkTL42dzvnylzX9C0tv2
 x5Y7pf3V6aY9QEzmVmdfLk9nCfuF6gGg4uchtvCfLVp4KoAVLvmXXO9udbU7LELfvUvPwsEyQrN
 o7KGgn2QAHteOXuS815GS7VTfpnGPx/PHQi+fH/6wUPbH9ltkX6h1GmmFLvx+6dRk/W5i6Cw0FR
 V3nyvAGwmWbkSQYTP1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040

--gta6Z+v/F3r4z9aa
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: stmmac: VLAN RXC guards inert due to
>   stmmac_phylink_setup() workaround
> - [Low] net: stmmac: Fixes trailer cites wrong commit 4218647d4556
> --
>=20
> commit e3d5e27cbbc5b4d6acaf50524ce23c0bf6c5eda7
> Author: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> > net: stmmac: keep RXC running while accessing VLAN registers
> >
> > The DesignWare MAC needs the receive clock to be running when the VLAN
> > filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
> > MAC_VLAN_Tag) are accessed. The PHY may stop RXC during EEE LPI, so a
> > VLAN add or delete issued at that point can time out and leave the
> > hardware filter out of sync with the software VLAN state.
> >
> > The VLAN callbacks were left unguarded (with FIXME comments) because of
> > the assumption that they could not sleep. They are in fact invoked in
> > process context under RTNL - both vlan_vid_add()/vlan_vid_del() and the
> > NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO notifiers hold RTNL - so the
> > PHY RXC clock-stop can be blocked there with
> > phylink_rx_clk_stop_block()/unblock().
> >
> > Block clock-stop around the VLAN hash update, the per-VID filter
> > programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
> > from open/resume. Also hold a single block across the whole
> > stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes a=
re
> > covered, instead of the two narrow windows around the DMA reset and the
> > VLAN mode setup.
> >
> > Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE suppo=
rt")
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> [Severity: Low]
> Does the Fixes tag point to the right commit?  4218647d4556 ("net: stmmac:
> convert to phylink managed EEE support") did not introduce PHY RXC clock-=
stop
> or the clock-stop guards modified here.
>=20
> phylink_rx_clk_stop_block() was added in ddf4bd3f7384 ("net: phylink: add
> functions to block/unblock rx clock stop"), and the stmmac guards and VLAN
> FIXME comments came from dd557266cf5f ("net: stmmac: block PHY RXC
> clock-stop").
>=20
> Pointing Fixes at that commit directs automated stable backports to kerne=
ls
> that lack those helpers and stmmac_vlan_restore(), which was added in
> bd7ad51253a7 ("net: stmmac: Fix VLAN HW state restore").  Should this cite
> dd557266cf5f ("net: stmmac: block PHY RXC clock-stop"), or drop Fixes?

ack, I will drop the Fixes tag in v2.

>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 3a00e4a01394f..ed60da4d33871 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -7129,12 +7122,14 @@ static int stmmac_vlan_rx_add_vid(struct net_de=
vice *ndev, __be16 proto, u16 vid)
> >  	if (be16_to_cpu(proto) =3D=3D ETH_P_8021AD)
> >  		is_svlan =3D true;
> > =20
> > +	phylink_rx_clk_stop_block(priv->phylink);
>=20
> [ ... ]
>=20
> > @@ -7201,10 +7195,12 @@ static void stmmac_vlan_restore(struct stmmac_p=
riv *priv)
> >  	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
> >  		return;
> > =20
> > +	phylink_rx_clk_stop_block(priv->phylink);
> >  	if (priv->hw->num_vlan)
> >  		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
> > =20
> >  	stmmac_vlan_update(priv, priv->num_svlans);
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> >  }
>=20
> [Severity: Medium]
> Are the new phylink_rx_clk_stop_block() guards in the VLAN paths currently
> no-ops on the PHY?
>=20
> When CONFIG_VLAN_8021Q is enabled, __stmmac_dvr_probe() sets
> NETIF_F_HW_VLAN_CTAG_RX before stmmac_phylink_setup() runs, where the
> workaround from c171e679ee66 ("net: stmmac: Disable EEE RX clock stop when
> VLAN is enabled") is still in place:
>=20
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_phylink_setup() {
> 	...
> 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> 		config->eee_rx_clk_stop_enable =3D true;
> 	...
> }
>=20
> Because config->eee_rx_clk_stop_enable stays false whenever VLAN is enabl=
ed,
> phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() skip
> phy_eee_rx_clock_stop(), leaving EEE RX clock-stop permanently disabled a=
nd
> the VLAN timeouts described in the commit message unreachable.
>=20
> When CONFIG_VLAN_8021Q is disabled, the VLAN callbacks are unreachable and
> stmmac_vlan_restore() returns early.
>=20
> Should the stmmac_phylink_setup() workaround be removed once remaining
> RXC-dependent paths (such as stmmac_set_rxfh() and tc_config_knode()) are
> guarded, or should the commit message note that this change is preparator=
y?

This is a preliminary patch to remove NETIF_F_VLAN_FEATURES dependency. I w=
ill
make it clear in the commit message in v2.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261207-stmmac-rxc-=
clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com?part=3D2

--gta6Z+v/F3r4z9aa
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxfvXwAKCRA6cBh0uS2t
rG+EAQCEbgq/V3Rwd+d5GB7BngPwtUF+b1PYsSS6xmdCTfe/dAEA29j3hBqBZhZA
DtoCjdQMWT5Yg/N0Pwx3WvSlONXlXgA=
=6T+i
-----END PGP SIGNATURE-----

--gta6Z+v/F3r4z9aa--
