Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999878;
	b=U2V9XZYmUNnpmV0j6ra2KyHDp9Qvtf+bBq0NZoct3SDdoWhChbzHdtWbJfnyJr41X064
	 O1i4g2zBxUpwdK4vvpizzqwSoXDNW4SLva9KlveRa+An0zITEKKoxnlXCFA4xRTfxkdLs
	 QtmALq3JJm9gQnODtqEsFZETcYWkEhGHrZVyjXg/QQh2UK2pGsBn1Zet4mrtNE2FgwA3s
	 jRB+8EPSw4rYamfIe5m4RInUcY4fLXg6NVGX2MmygQya1vXxMdNf4Oe2BGIWzkXwMyMoK
	 enmXJ+Pa7E12zUaE6RrzICKuN2MKsuhuXx/tbWcXOGxPkrlqKzQu9owD+HkEBGDxbTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jYy7QBmcvlZ6rhPufb+jRUEcWEsPwn2j3YJuUJSHk+U=;
	b=5o9kFW9zIneH+J20Q7xgsbi4Yfk3qA7m1y1y20evaaOGEMvbFK196JsC/NTQgmVpilPH
	 ArdtVc8iA0vhXMzbthUYfqeJVETjLmoPgfXVMo6ZfE1CVFZwPpG1XhQch2eNu+Va3hTty
	 bWRshFoqRPQbCJDA9NlDvwsCfQGWx7fyyAxaSxk3N9h4HQbnVT6iNyJ9gT6dUxzye3NKK
	 zoBtNo0VekPl8Qkum4Mhnb18qLSHrQz7ymPCY0DBhxr++IBF8C4VfiU6I7PLNSM3XzkAL
	 dhVXqBXwSrkgLyxYh0TVBDBEEu4oWyplLr+G3WM18uFUF2Po5QT0rgeGpWjIAw4FpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QI6xM6Kc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZV+tO58;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B503606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B503606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QI6xM6Kc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZV+tO58
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCqP074224
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jYy7QBmcvlZ6rhPufb+jRUEc
	WEsPwn2j3YJuUJSHk+U=; b=QI6xM6KcK2Pt7IhoII6TtUmhWNOK4W6WEjdNLFCT
	N67XiMEunyaUUqRqS/aZhZq3IliOkYJAxpHm3LHXp+WmvBBdevvSsPbDpyyJYAC6
	TCkFuL5OPc08ky4VR3iUtyGwLkV9mOX6As1JbdIB7ESswgwqWME9cJbE12ambKOF
	Rk3MkPJGjfSMJfQTeQpGRRWOoN6HW73yKZoVC6lzJFG6Q+YLYc5hbKXkhuouZKZR
	7Ycfmmi6KFlGMBz6W5TTwuiUTHZ9ZBCCBdgsSdzLQVfRl5xafD9aZZBOnK54x9qg
	JZfsHELHXg75//ndKKk7bc6Ph74irTwU2c/02SGUw6Bffg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91ps5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 14:37:56 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7b206156cc6so844855137.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 06:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999876; x=1797604676; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYy7QBmcvlZ6rhPufb+jRUEcWEsPwn2j3YJuUJSHk+U=;
        b=cZV+tO58E1SmdahH3pF3W6xPKb6Umm4q3+6SA8FNYx9lGaE2+mO5iDtUl1fUgqLPKk
         rEUw/kJDt7pcuABc/mmj++PnSZBLTmBq0gkzP90+1JOcoJyRULKmZdNZegOTlb4Ts1UA
         2czGTISBh62IHO0fKE4YwNyvriN33mRy2yQQnRImEwj1sPB/85XkrgeFIqGxXMqNrq+p
         +oOjSVFbL/ArxlSHd6HC1jvq97owTQm0qR4ZCtFWRpamcV2tqA9R/LwFR82fSuiiYEsx
         e+rMxA/KkF/rBBrc6TP5X6Zp6Z9WyZzkOggRHkZlHrVLnDAt4LRa3Fxeo1l/Gwqf0XG2
         +hDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999876; x=1797604676;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYy7QBmcvlZ6rhPufb+jRUEcWEsPwn2j3YJuUJSHk+U=;
        b=CVZlbmauBDrjrEj9sk/NmCJTkw+aHwzO/B7tSnMle3EPo2Vm3RQ/XYalxXj9mHfkDG
         5VZ3CP9JlbjfeKm+0mBKqCDz5JIHasLZMl6Q/BLaJPrRRtCLOHXspLEAs31iBrR8lhKk
         8j8yyacawxPvtuNOtr9iQdv7D1mwBnBe1NEujnkYk2ccNLYC1CeEZfpTcF4ZfYz6F8cn
         VwJBbKvWAxJSH5FpqrRrsWju/JXhB/h8tKIc3K9HVY676XJ/BnvPakgAN+WyJxWHuMP4
         J3dEj82GGIqJ8s+jJyln7k4JTkP+zrjA0r4utPL69eQ2prNqtWmm6iuY4Pth1bv15xwH
         OIqQ==
X-Forwarded-Encrypted: i=1; AL+hErEljpEz+4BbzKUziujjF9Ohq6FtdOEFqMUnBCOaNnWRiEBadDcSxlsPYWzvVyIWgoeGfe9S4kaC+o8ZlQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHo1TsKxGLQDtwp8ByfQFP09UI04GmypWkHQkYB9YDKWkoUVb2J
	+zO+CIUbKm4h4nauc2CfMewHYsMgMiBY+Kr9jOXxFA58UFsRBUH4PrUovvDnRR0xbR4hssZF9cQ
	fD1tZUxcACNZm3oPWSw/vxOOp6gj91eFb182PqGbwRDFGUHKEqO090tj+bbhcfDl5jw==
X-Gm-Gg: AZFdTZcgSPQyjt6qlX19/AdZV+vlr5Sj3IeuEn+7d1QAr4n384FnX4uqoS7WUbFDtC2
	ulTHd0nPl4WuKsN5YpjDE/NcYqf7cWap6oz/saT/4m72SGEjxh/OIxgVyamp3jz9D4sl5iNs8vZ
	7QIPMke6Oymta0VA39jNf9ibsnO01iX6PZtYh6fo/yVQcBKvv3vogb86pmwe5gHZ+HMxm3weq8Z
	yJO8I0HkAF4QkeHYnKn6TTnqcUUJGYGKUgyleOGy3cgBpkjdAdpvIYA4rdhnGZpxxfZ5FbwymVG
	n1eVZwcLyaDs8k1LDgwsOA6Ik+LdxAkqs0PYb8/IKMUG9bRvbQOMGkjf0GH7F7LVuCv2YNqGf4R
	p5ZlRlrdCN+mHJ2Ht87QD2Qhg/HtyJdwN/LN/OFMccSgf/Yp7N+F6sPtmQ7tcyQM=
X-Received: by 2002:a05:6102:808a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7db732fcc69mr2363376137.32.1796999875411;
        Fri, 11 Dec 2026 06:37:55 -0800 (PST)
X-Received: by 2002:a05:6102:808a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7db732fcc69mr2363339137.32.1796999874638;
        Fri, 11 Dec 2026 06:37:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm6074957f8f.9.2026.12.11.06.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:37:53 -0800 (PST)
Date: Fri, 11 Dec 2026 15:37:53 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 1/2] net: stmmac: implement
 ndo_set_rx_mode_async callback
Message-ID: <axwKwYvRA6zqdl-S@lore-desk>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <20261210-stmmac-rxc-clock-fix-p0-v2-1-eded2a70d723@oss.qualcomm.com>
 <96f786da-2ee2-4058-b401-c6620990eef8@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="i+nUZhEd5SYgDgCy"
Content-Disposition: inline
In-Reply-To: <96f786da-2ee2-4058-b401-c6620990eef8@bootlin.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX4ypG7P9HH4S0
 emK8893+7/dOfzMJ27s936LWhaaU55zmU3auD6kDTVuQWHQ0No5uQZCyDqzBjNx3gz4g5/DJABx
 +93cEZoENqZmvf4mLLFT+vq88Nc7H/k=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0ac4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=p5HornLiqJpxwEfiY4UA:9 a=CjuIK1q_8ugA:10 a=tBK8ZEkJJc6rMQ8AvyUA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: dcTkuVfOnu95log8PNLLihy4GaBq7p2j
X-Proofpoint-ORIG-GUID: dcTkuVfOnu95log8PNLLihy4GaBq7p2j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX2GIEAGG8XOVz
 f2Tqgnzh1NqhdCQ9D2GYw8S6SIDeL2+vOyXDgCwadEwIRjRyVprQRjbkNVzCIlNfCkO7H0zP6g6
 f6de6rexxNlQbHcpvcGRj3WAelyN4FGsUJXkoL3PIoVCu60fy0Qqr8/UQIpsOJdo117htg4LP/G
 q470qpKtg2G1nUygTCdLAupNUaG5AaOBp5lJyiY/59Lov4igq87zLQd7PIQKbVa7gV4cycASVkc
 ma5NFi2Fdx7WI44i7NUseGtVDzlbnpRClvPwc5FrqJ3LbCHL+caIIc6fiPEmcW9qWOIfFhlNczs
 z9ryoPy8PDhysCdhZZfl2e1lBQ1P7hvfm3vpleEFgrgUkA0TanSjc5c3vVTInoz8SLKM7nGMinD
 bg+9rw5qX+AtWz+rY9SCmBkurBDU3A+0gIw3vuy2wQ0U9Qp580H9ym3Uv59fp6HomxXWUcTWa1W
 tJ3ZbFqYOKSPDDZE41Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

--i+nUZhEd5SYgDgCy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Lorenzo,
>=20
> On 12/10/26 12:10, Lorenzo Bianconi wrote:
> > The DesignWare MAC requires the receive clock to be running when the MAC
> > address and multicast hash filter registers are written. When EEE LPI is
> > active the PHY may stop RXC, and a filter update issued while RXC is
> > stopped can be lost, leaving the hardware filter out of sync with the
> > software address lists.
> >=20
> > ndo_set_rx_mode() is called in atomic context under netif_addr_lock_bh(=
),
> > while phylink_rx_clk_stop_block() requires RTNL and may sleep (MDIO
> > access), so the RXC clock-stop cannot be blocked around those register
> > writes. This also addresses the FIXME in stmmac_set_rx_mode(), which th=
is
> > patch removes.
> >=20
> > Switch the driver to ndo_set_rx_mode_async(), which runs in process
> > context under RTNL. The callback blocks PHY RXC clock-stop while it
> > programs the filter. The async callback runs without netif_addr_lock
> > held, so pass the unicast/multicast snapshots supplied by the core
> > through the mac set_filter op instead of walking the live dev->uc/dev->=
mc
> > lists.
> >=20
> > Keep stmmac_set_rx_mode() for the direct change_mtu() and resume()
> > callers; it now takes netif_addr_lock_bh() while programming the filter
> > and blocks RXC clock-stop around it too.
> >=20
> > The selftests change the MAC filter lists while holding RTNL (ethtool -=
t),
> > so the deferred rx-mode work cannot run before the loopback check and t=
he
> > filter tests time out. Flush the pending update with netif_rx_mode_sync=
()
> > after each address list or promiscuity change, so the hardware filter is
> > up to date before the loopback checks and before the next test runs.
> > Export netif_rx_mode_sync() so the stmmac module can call it.
> >=20
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
> For clarity, can you split this down further ? The uc/mc parameters now
> being parameters to a bunch of helpers can be split into a dedicated
> patch.
>=20
> Looking at the end result, we have a sync and an async version of the
> set_rx_mode stmmac helper.

ack, fine. I will look into it in v3.

Regards,
Lorenzo

> So, we could use the sync version in the selftest, and avoid exporting
> the netif_rx_mode_sync() helper, am I correct ? Sorry I didn't spot that
> when I made the comment on the previous patch.
>=20
> Also, I'd put the selftest fix in a dedicated patch, I'm OK with
> the ethtool -t selftest not bisecting cleanly.
>=20
> Thanks for that work anyway, nice to see that FIXME go away :)
>=20
> Maxime
>=20
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 +++++----
> >  .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 ++++++----
> >  .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +++---
> >  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 +++++----
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 +++++----
> >  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 ++-
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 37 ++++++++++++--=
--------
> >  .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++++++
> >  include/linux/netdevice.h                          |  1 +
> >  net/core/dev.h                                     |  1 -
> >  net/core/dev_addr_lists.c                          |  1 +
> >  11 files changed, 79 insertions(+), 47 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > index fdd0f53b4123..e1cd070914f0 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > @@ -725,13 +725,16 @@ static int sun8i_dwmac_rx_ipc_enable(struct mac_d=
evice_info *hw)
> >  }
> > =20
> >  static void sun8i_dwmac_set_filter(struct mac_device_info *hw,
> > -				   struct net_device *dev)
> > +				   struct net_device *dev,
> > +				   struct netdev_hw_addr_list *uc,
> > +				   struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D hw->pcsr;
> >  	u32 v;
> >  	int i =3D 1;
> >  	struct netdev_hw_addr *ha;
> > -	int macaddrs =3D netdev_uc_count(dev) + netdev_mc_count(dev) + 1;
> > +	int macaddrs =3D netdev_hw_addr_list_count(uc) +
> > +		       netdev_hw_addr_list_count(mc) + 1;
> > =20
> >  	v =3D 0;
> > =20
> > @@ -740,14 +743,14 @@ static void sun8i_dwmac_set_filter(struct mac_dev=
ice_info *hw,
> >  	} else if (dev->flags & IFF_ALLMULTI) {
> >  		v |=3D EMAC_FRM_FLT_MULTICAST;
> >  	} else if (macaddrs <=3D hw->unicast_filter_entries) {
> > -		if (!netdev_mc_empty(dev)) {
> > -			netdev_for_each_mc_addr(ha, dev) {
> > +		if (!netdev_hw_addr_list_empty(mc)) {
> > +			netdev_hw_addr_list_for_each(ha, mc) {
> >  				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
> >  				i++;
> >  			}
> >  		}
> > -		if (!netdev_uc_empty(dev)) {
> > -			netdev_for_each_uc_addr(ha, dev) {
> > +		if (!netdev_hw_addr_list_empty(uc)) {
> > +			netdev_hw_addr_list_for_each(ha, uc) {
> >  				sun8i_dwmac_set_umac_addr(hw, ha->addr, i);
> >  				i++;
> >  			}
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c b/dri=
vers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> > index 66337cfd9824..1630f1072e55 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c
> > @@ -147,7 +147,9 @@ static void dwmac1000_set_mchash(void __iomem *ioad=
dr, u32 *mcfilterbits,
> >  }
> > =20
> >  static void dwmac1000_set_filter(struct mac_device_info *hw,
> > -				 struct net_device *dev)
> > +				 struct net_device *dev,
> > +				 struct netdev_hw_addr_list *uc,
> > +				 struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	unsigned int value =3D 0;
> > @@ -156,7 +158,7 @@ static void dwmac1000_set_filter(struct mac_device_=
info *hw,
> >  	int mcbitslog2 =3D hw->mcast_bits_log2;
> > =20
> >  	pr_debug("%s: # mcasts %d, # unicast %d\n", __func__,
> > -		 netdev_mc_count(dev), netdev_uc_count(dev));
> > +		 netdev_hw_addr_list_count(mc), netdev_hw_addr_list_count(uc));
> > =20
> >  	memset(mc_filter, 0, sizeof(mc_filter));
> > =20
> > @@ -164,16 +166,16 @@ static void dwmac1000_set_filter(struct mac_devic=
e_info *hw,
> >  		value =3D GMAC_FRAME_FILTER_PR | GMAC_FRAME_FILTER_PCF;
> >  	} else if (dev->flags & IFF_ALLMULTI) {
> >  		value =3D GMAC_FRAME_FILTER_PM;	/* pass all multi */
> > -	} else if (!netdev_mc_empty(dev) && (mcbitslog2 =3D=3D 0)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc) && (mcbitslog2 =3D=3D 0)) {
> >  		/* Fall back to all multicast if we've no filter */
> >  		value =3D GMAC_FRAME_FILTER_PM;
> > -	} else if (!netdev_mc_empty(dev)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc)) {
> >  		struct netdev_hw_addr *ha;
> > =20
> >  		/* Hash filter for multicast */
> >  		value =3D GMAC_FRAME_FILTER_HMC;
> > =20
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			/* The upper n bits of the calculated CRC are used to
> >  			 * index the contents of the hash table. The number of
> >  			 * bits used depends on the hardware configuration
> > @@ -194,7 +196,7 @@ static void dwmac1000_set_filter(struct mac_device_=
info *hw,
> >  	dwmac1000_set_mchash(ioaddr, mc_filter, mcbitslog2);
> > =20
> >  	/* Handle multiple unicast addresses (perfect filtering) */
> > -	if (netdev_uc_count(dev) + 1 > perfect_addr_number)
> > +	if (netdev_hw_addr_list_count(uc) + 1 > perfect_addr_number)
> >  		/* Switch to promiscuous mode if more than unicast
> >  		 * addresses are requested than supported by hardware.
> >  		 */
> > @@ -203,7 +205,7 @@ static void dwmac1000_set_filter(struct mac_device_=
info *hw,
> >  		int reg =3D 1;
> >  		struct netdev_hw_addr *ha;
> > =20
> > -		netdev_for_each_uc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, uc) {
> >  			stmmac_set_mac_addr(ioaddr, ha->addr,
> >  					    GMAC_ADDR_HIGH(reg),
> >  					    GMAC_ADDR_LOW(reg));
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> > index 94d24d355d95..450f83083796 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac100_core.c
> > @@ -76,7 +76,9 @@ static void dwmac100_get_umac_addr(struct mac_device_=
info *hw,
> >  }
> > =20
> >  static void dwmac100_set_filter(struct mac_device_info *hw,
> > -				struct net_device *dev)
> > +				struct net_device *dev,
> > +				struct netdev_hw_addr_list *uc,
> > +				struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	u32 value =3D readl(ioaddr + MAC_CONTROL);
> > @@ -85,13 +87,13 @@ static void dwmac100_set_filter(struct mac_device_i=
nfo *hw,
> >  		value |=3D MAC_CONTROL_PR;
> >  		value &=3D ~(MAC_CONTROL_PM | MAC_CONTROL_IF | MAC_CONTROL_HO |
> >  			   MAC_CONTROL_HP);
> > -	} else if ((netdev_mc_count(dev) > HASH_TABLE_SIZE)
> > +	} else if ((netdev_hw_addr_list_count(mc) > HASH_TABLE_SIZE)
> >  		   || (dev->flags & IFF_ALLMULTI)) {
> >  		value |=3D MAC_CONTROL_PM;
> >  		value &=3D ~(MAC_CONTROL_PR | MAC_CONTROL_IF | MAC_CONTROL_HO);
> >  		writel(0xffffffff, ioaddr + MAC_HASH_HIGH);
> >  		writel(0xffffffff, ioaddr + MAC_HASH_LOW);
> > -	} else if (netdev_mc_empty(dev)) {	/* no multicast */
> > +	} else if (netdev_hw_addr_list_empty(mc)) {	/* no multicast */
> >  		value &=3D ~(MAC_CONTROL_PM | MAC_CONTROL_PR | MAC_CONTROL_IF |
> >  			   MAC_CONTROL_HO | MAC_CONTROL_HP);
> >  	} else {
> > @@ -106,7 +108,7 @@ static void dwmac100_set_filter(struct mac_device_i=
nfo *hw,
> >  			   MAC_CONTROL_IF | MAC_CONTROL_HO);
> > =20
> >  		memset(mc_filter, 0, sizeof(mc_filter));
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			/* The upper 6 bits of the calculated CRC are used to
> >  			 * index the contents of the hash table
> >  			 */
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac4_core.c
> > index efbe2ec4c213..263d6da15c00 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
> > @@ -504,7 +504,9 @@ static void dwmac4_set_eee_timer(struct mac_device_=
info *hw, int ls, int tw)
> >  }
> > =20
> >  static void dwmac4_set_filter(struct mac_device_info *hw,
> > -			      struct net_device *dev)
> > +			      struct net_device *dev,
> > +			      struct netdev_hw_addr_list *uc,
> > +			      struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	int numhashregs =3D (hw->multicast_filter_bins >> 5);
> > @@ -536,18 +538,19 @@ static void dwmac4_set_filter(struct mac_device_i=
nfo *hw,
> >  		}
> > =20
> >  	} else if ((dev->flags & IFF_ALLMULTI) ||
> > -		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
> > +		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
> >  		/* Pass all multi */
> >  		value |=3D GMAC_PACKET_FILTER_PM;
> >  		/* Set all the bits of the HASH tab */
> >  		memset(mc_filter, 0xff, sizeof(mc_filter));
> > -	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc) &&
> > +		   (dev->flags & IFF_MULTICAST)) {
> >  		struct netdev_hw_addr *ha;
> > =20
> >  		/* Hash filter for multicast */
> >  		value |=3D GMAC_PACKET_FILTER_HMC;
> > =20
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			/* The upper n bits of the calculated CRC are used to
> >  			 * index the contents of the hash table. The number of
> >  			 * bits used depends on the hardware configuration
> > @@ -569,13 +572,13 @@ static void dwmac4_set_filter(struct mac_device_i=
nfo *hw,
> >  	value |=3D GMAC_PACKET_FILTER_HPF;
> > =20
> >  	/* Handle multiple unicast addresses */
> > -	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
> > +	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
> >  		value |=3D GMAC_PACKET_FILTER_PR;
> >  	} else {
> >  		struct netdev_hw_addr *ha;
> >  		int reg =3D 1;
> > =20
> > -		netdev_for_each_uc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, uc) {
> >  			dwmac4_set_umac_addr(hw, ha->addr, reg);
> >  			reg++;
> >  		}
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf..5527d825a299 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -498,7 +498,9 @@ static void dwxgmac2_set_mchash(void __iomem *ioadd=
r, u32 *mcfilterbits,
> >  }
> > =20
> >  static void dwxgmac2_set_filter(struct mac_device_info *hw,
> > -				struct net_device *dev)
> > +				struct net_device *dev,
> > +				struct netdev_hw_addr_list *uc,
> > +				struct netdev_hw_addr_list *mc)
> >  {
> >  	void __iomem *ioaddr =3D (void __iomem *)dev->base_addr;
> >  	u32 value =3D readl(ioaddr + XGMAC_PACKET_FILTER);
> > @@ -515,17 +517,18 @@ static void dwxgmac2_set_filter(struct mac_device=
_info *hw,
> >  		value |=3D XGMAC_FILTER_PR;
> >  		value |=3D XGMAC_FILTER_PCF;
> >  	} else if ((dev->flags & IFF_ALLMULTI) ||
> > -		   (netdev_mc_count(dev) > hw->multicast_filter_bins)) {
> > +		   netdev_hw_addr_list_count(mc) > hw->multicast_filter_bins) {
> >  		value |=3D XGMAC_FILTER_PM;
> > =20
> >  		for (i =3D 0; i < XGMAC_MAX_HASH_TABLE; i++)
> >  			writel(~0x0, ioaddr + XGMAC_HASH_TABLE(i));
> > -	} else if (!netdev_mc_empty(dev) && (dev->flags & IFF_MULTICAST)) {
> > +	} else if (!netdev_hw_addr_list_empty(mc) &&
> > +		   (dev->flags & IFF_MULTICAST)) {
> >  		struct netdev_hw_addr *ha;
> > =20
> >  		value |=3D XGMAC_FILTER_HMC;
> > =20
> > -		netdev_for_each_mc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, mc) {
> >  			u32 nr =3D (bitrev32(~crc32_le(~0, ha->addr, 6)) >>
> >  					(32 - mcbitslog2));
> >  			mc_filter[nr >> 5] |=3D (1 << (nr & 0x1F));
> > @@ -535,13 +538,13 @@ static void dwxgmac2_set_filter(struct mac_device=
_info *hw,
> >  	dwxgmac2_set_mchash(ioaddr, mc_filter, mcbitslog2);
> > =20
> >  	/* Handle multiple unicast addresses */
> > -	if (netdev_uc_count(dev) + 1 > hw->unicast_filter_entries) {
> > +	if (netdev_hw_addr_list_count(uc) + 1 > hw->unicast_filter_entries) {
> >  		value |=3D XGMAC_FILTER_PR;
> >  	} else {
> >  		struct netdev_hw_addr *ha;
> >  		int reg =3D 1;
> > =20
> > -		netdev_for_each_uc_addr(ha, dev) {
> > +		netdev_hw_addr_list_for_each(ha, uc) {
> >  			dwxgmac2_set_umac_addr(hw, ha->addr, reg);
> >  			reg++;
> >  		}
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/e=
thernet/stmicro/stmmac/hwif.h
> > index 6895ae21f918..ee139725dac2 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
> > @@ -355,7 +355,9 @@ struct stmmac_ops {
> >  	int (*host_mtl_irq_status)(struct stmmac_priv *priv,
> >  				   struct mac_device_info *hw, u32 chan);
> >  	/* Multicast filter setting */
> > -	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev=
);
> > +	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
> > +			   struct netdev_hw_addr_list *uc,
> > +			   struct netdev_hw_addr_list *mc);
> >  	/* Flow control setting */
> >  	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
> >  			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c..e9eda9235b24 100644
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
> > +
> >  static void stmmac_set_rx_mode(struct net_device *dev)
> >  {
> >  	struct stmmac_priv *priv =3D netdev_priv(dev);
> > =20
> > -	stmmac_set_filter(priv, priv->hw, dev);
> > +	phylink_rx_clk_stop_block(priv->phylink);
> > +
> > +	netif_addr_lock_bh(dev);
> > +	stmmac_set_filter(priv, priv->hw, dev, &dev->uc, &dev->mc);
> > +	netif_addr_unlock_bh(dev);
> > +
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> >  }
> > =20
> >  /**
> > @@ -7585,7 +7592,7 @@ static const struct net_device_ops stmmac_netdev_=
ops =3D {
> >  	.ndo_change_mtu =3D stmmac_change_mtu,
> >  	.ndo_fix_features =3D stmmac_fix_features,
> >  	.ndo_set_features =3D stmmac_set_features,
> > -	.ndo_set_rx_mode =3D stmmac_set_rx_mode,
> > +	.ndo_set_rx_mode_async =3D stmmac_set_rx_mode_async,
> >  	.ndo_tx_timeout =3D stmmac_tx_timeout,
> >  	.ndo_eth_ioctl =3D stmmac_ioctl,
> >  	.ndo_get_stats64 =3D stmmac_get_stats64,
> > @@ -8678,9 +8685,7 @@ int stmmac_resume(struct device *dev)
> > =20
> >  init_coalesce:
> >  	stmmac_init_coalesce(priv);
> > -	phylink_rx_clk_stop_block(priv->phylink);
> >  	stmmac_set_rx_mode(ndev);
> > -	phylink_rx_clk_stop_unblock(priv->phylink);
> > =20
> >  	stmmac_vlan_restore(priv);
> > =20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/d=
rivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > index df696e2c1528..975dd90746c3 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > @@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *pr=
iv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D gd_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *pr=
iv)
> > =20
> >  cleanup:
> >  	dev_mc_del(priv->dev, gd_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *pr=
iv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D gd_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *pr=
iv)
> > =20
> >  cleanup:
> >  	dev_uc_del(priv->dev, gd_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *p=
riv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D uc_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *p=
riv)
> > =20
> >  cleanup:
> >  	dev_uc_del(priv->dev, uc_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *p=
riv)
> >  	if (ret)
> >  		return ret;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> >  	attr.dst =3D mc_addr;
> > =20
> >  	/* Shall receive packet */
> > @@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *p=
riv)
> > =20
> >  cleanup:
> >  	dev_mc_del(priv->dev, mc_addr);
> > +	netif_rx_mode_sync(priv->dev);
> >  	return ret;
> >  }
> > =20
> > @@ -848,6 +856,8 @@ static int stmmac_test_flowctrl(struct stmmac_priv =
*priv)
> >  	if (ret)
> >  		goto cleanup;
> > =20
> > +	netif_rx_mode_sync(priv->dev);
> > +
> >  	for (i =3D 0; i < pkt_count; i++) {
> >  		struct stmmac_packet_attrs attr =3D { };
> > =20
> > @@ -886,6 +896,7 @@ static int stmmac_test_flowctrl(struct stmmac_priv =
*priv)
> >  cleanup:
> >  	dev_mc_del(priv->dev, paddr);
> >  	dev_set_promiscuity(priv->dev, -1);
> > +	netif_rx_mode_sync(priv->dev);
> >  	stmmac_sft_remove_pack(&tpriv->pt);
> >  	kfree(tpriv);
> >  	return ret;
> > diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> > index 694b6d29f680..506a048931a9 100644
> > --- a/include/linux/netdevice.h
> > +++ b/include/linux/netdevice.h
> > @@ -5233,6 +5233,7 @@ static inline void __dev_mc_unsync(struct net_dev=
ice *dev,
> > =20
> >  /* Functions used for secondary unicast and multicast support */
> >  void dev_set_rx_mode(struct net_device *dev);
> > +void netif_rx_mode_sync(struct net_device *dev);
> >  void netif_rx_mode_schedule_retry(struct net_device *dev);
> >  int netif_set_promiscuity(struct net_device *dev, int inc);
> >  int dev_set_promiscuity(struct net_device *dev, int inc);
> > diff --git a/net/core/dev.h b/net/core/dev.h
> > index 4e9e8cd15697..eda16e148396 100644
> > --- a/net/core/dev.h
> > +++ b/net/core/dev.h
> > @@ -177,7 +177,6 @@ void __dev_set_rx_mode(struct net_device *dev);
> >  int __dev_set_promiscuity(struct net_device *dev, int inc, bool notify=
);
> >  void netif_rx_mode_init(struct net_device *dev);
> >  void netif_rx_mode_run(struct net_device *dev);
> > -void netif_rx_mode_sync(struct net_device *dev);
> >  void netif_rx_mode_cancel_retry(struct net_device *dev);
> > =20
> >  /* Events for the async netdev work, tracked in netdev->work_core_pend=
ing. */
> > diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
> > index 1a8e47244223..e8fe494b830e 100644
> > --- a/net/core/dev_addr_lists.c
> > +++ b/net/core/dev_addr_lists.c
> > @@ -1642,3 +1642,4 @@ void netif_rx_mode_sync(struct net_device *dev)
> >  	if (__netdev_work_core_cancel(dev, NETDEV_WORK_RX_MODE))
> >  		netif_rx_mode_run(dev);
> >  }
> > +EXPORT_SYMBOL_GPL(netif_rx_mode_sync);
> >=20
>=20

--i+nUZhEd5SYgDgCy
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxwKwQAKCRA6cBh0uS2t
rK11AQC2GDcfONT/DfHDEtEWI+WEceqrcKltn2mXUzj9LojYwwEAz/V70UPawmBA
3lybfSl02oRLlQ0g7sORCnla6/MmqAk=
=TQPO
-----END PGP SIGNATURE-----

--i+nUZhEd5SYgDgCy--
