Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374764;
	b=CKX0QvosQWaF3gcMrNXvVyJ45c4CGB4tT7t51XGjUvEA4BTP3Oz8f2eDbFOo/evXjDYr
	 xfL9VhWp4srfx160MEFDTGZzznDxL1odFkfGNu29vQqBkHFxgyHEfUHaqJF0oAkbYOS+0
	 9PrJTKHIOco8+2mq6djuQ7zYDkfPwvEGFfifb+0M4m20t0URXs7ilkQuoIzpYBwfpXmYl
	 EE0DrebY0xB2OtH1DF7e86nsMymjKST29fSlJ7/S6KD18ru3QuUYGGo7ZUecIaaYqFqES
	 nzUM4V+rRXyirTg8ZQSFJ9mboKNEkYBO6WwEa5UuYTj4yAmBW5MCawn5PaOadlsjA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
	b=US2JcWG5mfcngFQneNctLHRe+DwGg8FGlUAXAmLUz05ZbyAbSzyuH35zJC+aXlepTG31
	 ukoqi7ylSEnbPHOIk9UN+KmNhj8gmfKmrqXQXlvpQQyWUurn+cUFi18yPzjZbIkCLafJv
	 e1OQD0dXhKDt/7t9lumGocyAr1f6zDv7y5oVL8aNLRcP/c8+dGTZTF3tIMX1knXRqZMaW
	 KSLYfwBSB9tqtQgADekLMVViuLuD+R4Cod2QahZD+HNvtC/0KmfQg05a8Oal9OIIEMADX
	 l3PYUhOu0yzyWiCBaV24U3NmwXRugVBPtdKQfYnUl8azB4M4txEYdLJ0yAbAF5772EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7lOJbO7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwcVJpUA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796CF606A32D
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 08:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 796CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7lOJbO7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwcVJpUA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45HKgE2077134
	for <linux-sunxi@lists.linux.dev>; Fri, 4 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qOcdz5nSsDWW/TgcEE5jRohi
	6qeuE0x7zuYp6dDizQU=; b=f7lOJbO7bkxMviB+aPO6FLzVojPitLvrOOAlzz59
	9zaXVf6e54aL48pxzKtVyxhvPOfqgxpdQiv+lmFbG3VD7W4IVZ3ZIaZqRy+mPwUy
	LIxazsghUMlaS5MjEowzzurqV8FJlcN+fP6UVKw/wkyHRksT48FMHozx5lCBzOgg
	Dib0DVOwxDUgEi2y+LRzCICe2wQihafnwlvlxxnIHWH110VHKIiPl/R02ZaXqVC9
	BZ7sk90BtaYdPB550QU06zlE6EJVqirgT/AeoRQshDSHr4R2hmZN/AsnkMV7Tl3E
	node4Je54fR3uA1lfWhDWqV2abkioFmpR55kUecCu2RwVQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgnhe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 08:59:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so104702385a.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374761; x=1796979561; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
        b=DwcVJpUAQR3DqdEv+pSalDx/1reODOHgB4auJtJ7dt0uMhF4QVorCyWvhA6gXgjFlj
         gNybGwlatcWH9K5tTsZgjGZ0WzN5DMZmCrdAVmSa6eYKIMgLgdT9p4bA+C0nlYRVrt5m
         0Ith7989YLu/i2uIrg1JxDlarY3JiDsdx7rclLrryImG5uqgakXb65O7QT3/QPAhYiOV
         mwtB7ISQyZYOVtXXy5eFM5Ai8JsV1JhMVJ9OUU00wi6+qJMrzdVtwB0SFYUNULWYlMAZ
         pQc+lKqEm/BSxeQMUs6/UsSxZfbaycApuvTckgXh8LeKIE8znZlJb/fuVLU88FB+pYam
         7iVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374761; x=1796979561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOcdz5nSsDWW/TgcEE5jRohi6qeuE0x7zuYp6dDizQU=;
        b=wykc0rV8dUCgR4B4w+fF6+iw1KY71LbplnCgqJxey0guVIe5s/8T1I22GjXbj57WPs
         qIks33p5A59RxNro18/wCqGMiKjl8ugXLBIXBrWuhv9hBPZ1fWg29L/jIddWtLwJmy0e
         tl68tIydCN4HHMgw8vqC3FjHWsqHQVdQWG9CAgq0MIzmT2ccMTcDZx9HwGLGPu53XYcL
         3yHWdiNquJq1O9B8dMuVtYtaK/H9Zwkm/izkb+I+MELpJU7P30txAY2zAq2Goo+Av0hG
         J2I2XwSsp6s24WxhOu7HE8Bh6vPYJm/KUX6ogx3qQEt6KaaizxErxcb5VVxtA1rSRH9n
         5DjA==
X-Forwarded-Encrypted: i=1; AL+hErFZ6C3zdhUXIiSDRArX9m1z5XTOuuGWucJI1Ov0PoIRWSZdplpR+Cdiqzbs5j9P67+Q8CJZj4b9+SVkhA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9GmLGKnH1zKpDlhmAeyTA8EvR3fQM6yHG8I3vRsy/j4wSSzdDG
	ix4ezntNII+0HiIQ8bCz9AZar4jbp6Ij6JrA9gi+z/aN6EHbmMYWLFOhaxSHKFWn1qQhZxykhiJ
	1b4O8WVEM4D5aLBBzKaFJBnZQ4U14iBlXJmYPI5j1EtJ1jP5ziM/ax8J9yBVV/y8Tog==
X-Gm-Gg: AZFdTZeFMETj57nDH1Bv+kGPLYAMUNZVPrkIf3tKYAJMzFWTci8wcTOWr00PPScJQH+
	1Mmp0TliewLLu67mzZkCwzVXsk0//nn15QQSvANMy+F56oR0mrc9VEXSJiPpA6BxSRgKMKfhfbT
	QNAjyCp0V8lqwQ2XHNYQhze9kjyGxogPm7ZlKjz1sVZU2WjDHNHvyGLYfl6zj/n/cvMLTbPqlSf
	2i7pwm6IZX1o3DNlzdeGXPm+Whsc4Fc83xG9Kc6pyOJvDe7KFDbEZ17/L8iJgWDwoZV1Qwjn+1j
	rs/maMGZK6xYb7aHbnSmkUNjeD8VZYhRPGtWWtByPwVEwmeQOPhIOG8q54oIg4CgkoPoVZ9It6F
	PcCpmQ95QavYz1Sg9UDKC+TUApK0G/32MHVNGWWbgq7BpGqeJMSy6HU8l2fFE/Q==
X-Received: by 2002:a05:620a:4413:b0:93f:1936:b20a with SMTP id af79cd13be357-94a82e15f0cmr193845185a.76.1796374761225;
        Fri, 04 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a05:620a:4413:b0:93f:1936:b20a with SMTP id af79cd13be357-94a82e15f0cmr193840885a.76.1796374760566;
        Fri, 04 Dec 2026 00:59:20 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm43059995e9.8.2026.12.04.00.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:59:19 -0800 (PST)
Date: Fri, 4 Dec 2026 09:59:18 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
        davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Nicolai Buchwitz <nb@tipi-net.de>, thomas.petazzoni@bootlin.com,
        Alexis =?iso-8859-1?Q?Lothor=E9?= <alexis.lothore@bootlin.com>,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
Message-ID: <axKA5ry_y6xtxw7F@lore-desk>
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="6VChsmVOFxTgW2WY"
Content-Disposition: inline
In-Reply-To: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1280ea cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=P-IC7800AAAA:8
 a=EUspDBNiAAAA:8 a=7nEZQZkm6ugbmrWLwcwA:9 a=CjuIK1q_8ugA:10
 a=LvgjJtUaS5z5E0CIcmMA:9 a=bTQJ7kPSJx9SKPbeHEYW:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX976gngaglO27
 CEP9UvhHjMTLeXf69JK1n1yQ46FQWBwdwi7G2ncDcECxD7nGf+5ry+jm3Nh2Y29k4cvXi5nUT3V
 Jpmie6lrswY/0eaJGK5CBAu76uv7YpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX9kPB+FHf3akq
 W0u5MRoVI2mbrZrtDQRriqFmllI+VjFfGAKmJJCvqjgkPQYJ0VfHTMsZlu03sscPi/UnsaGhwIo
 0fE+cGuwMdzeLc4l+rOufX6Oad/9eJ/zX6sDKbCNwdlbBfgODNb7unQ2Y5cBgreRNB2A0Qf9vvu
 KTlvgiF02cetJdVOXYEB/B26WWvGEjf36uKDcjLUbB5jvGc6sdwyNpRCzJyYx6eKXL7N723D5Qo
 wdaUA40PZlMjvYZvDAvOxNDskNQYS4P9k9NLIz6nnoEtG0nhgnfLPgvsTA/RmOUkkE5DkocKi1U
 d9WZgM1oObNX03Qv8rvbBu68KdvML792yaAoWd9odRIqWE+PWmGaMrIEp5Vdd/Sh55rQ7GAYu0x
 vV+P4xWnATQK2ajeVDZfQN4fU6wNE8EyjsrnxyiEKe2fyhLwTxlLWNdRJSaIl48x5q9qKCSyQ7W
 yJA2wDeFl06r8MH3Hjg==
X-Proofpoint-GUID: 4IpVtkz449LsHzd64UgPSKzDhvDuasy9
X-Proofpoint-ORIG-GUID: 4IpVtkz449LsHzd64UgPSKzDhvDuasy9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040035

--6VChsmVOFxTgW2WY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> On dwmac sun8i, the TX pause behaviour is controlled via 2 registers:
>=20
>  - TX_FLOW_CTL_EN, to enable/disable TX pause and set a few extra pause
>    params,
>=20
>  - EMAC_RX_CTL1, that configures the fifo thresholds to start/stop
>    sending pause frames
>=20
> EMAC_RX_CTL1 also configures the DMA engine, to enable/disable it as
> well as start/stop it. There's a chance for a race if we trigger an
> action that starts the DMA engine at the same time as we configure
> pause.
>=20
> Let's move the threshold setup in the DMA configuration path, making it
> the only piece of code that touches this register. This is OK, as we
> just set the thresholds, we don't change the FC status. That's also
> what's done in other glues.
>=20
> The thresholds are now configured unconditionnally, that's also OK as
> it doesn't affect anything else that TX FC, and only if it's enabled in
> HW.
>=20
> This didn't happen before, as we didn't configure the thresholds up
> until:
>=20
> commit 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when th=
e RX FIFO fills")
>=20
> This was reported by Sashiko when submitting the above patch. I've
> tested this on Allwinner H2+, but only to make sure FC still works, I
> haven't tried to reproduce the race.
>=20
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c   | 17 ++++++-----------
>  1 file changed, 6 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 613199da57c1..5a660d22b219 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -562,6 +562,12 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct=
 stmmac_priv *priv,
>  		else if (mode < 128)
>  			v |=3D EMAC_RX_TH_128;
>  	}
> +
> +	v &=3D ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
> +	v |=3D EMAC_RX_FIFO_FLOW_CTL |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);
> +
>  	writel(v, ioaddr + EMAC_RX_CTL1);
>  }
> =20
> @@ -774,17 +780,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_=
info *hw,
>  		v &=3D ~EMAC_RX_FLOW_CTL_EN;
>  	writel(v, ioaddr + EMAC_RX_CTL0);
> =20
> -	v =3D readl(ioaddr + EMAC_RX_CTL1);
> -	v &=3D ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
> -	       EMAC_RX_FLOW_CTL_TH_DEACT);
> -	if (fc & FLOW_TX)
> -		v |=3D EMAC_RX_FIFO_FLOW_CTL |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
> -				EMAC_RX_FLOW_CTL_TH_2K) |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
> -				EMAC_RX_FLOW_CTL_TH_4K);
> -	writel(v, ioaddr + EMAC_RX_CTL1);
> -
>  	v =3D readl(ioaddr + EMAC_TX_FLOW_CTL);
>  	v &=3D ~(EMAC_TX_FLOW_CTL_EN | EMAC_TX_FLOW_CTL_ZQP_FRM_EN |
>  	       EMAC_TX_FLOW_CTL_PAUSE_TIME);
> --=20
> 2.56.1
>=20

--6VChsmVOFxTgW2WY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKA5gAKCRA6cBh0uS2t
rNqFAP9vesUQtdoCeyt4SkuGGL8ZpvviHFXElUaUOlWtjPmWHQEAoGhdppBi6Kai
UiqScDdBz8ILL1u+JrN2dzHTcgxziAQ=
=my/4
-----END PGP SIGNATURE-----

--6VChsmVOFxTgW2WY--
