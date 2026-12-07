Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624034;
	b=D37rrGeolaPSA6gtcc+YqknlrYWwkNesa26z05Oo9ISmN3nB2ijqj1q9eTa+bN8NhOAN
	 0bJbAYkG9GayThfdStWbf3kwbHwgdcQHxeX/+FwI/QRnMqbUTutSjZJyxf5/jc4bcfkiy
	 NohIYCM/laU+60htK0nTUuZYjz+bkw2igfX20MIZgbO2GWdDTDuC+ju7j08cjGT1C1Aaj
	 VlaLTpjXpGRwmyrw83UWObXWanBoXht5s1RNzFfzhbFj25irA+NbR9skZvdVIm6C9/dbP
	 whJmAjNS4l/abXLjpf1RNP6sCfwta3ESU+CSzjtrTSnwZi0SNqQyi9xe/h2woAVVijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624034;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6D9w7rCSynqTrepScdZ2dWpp7TK7kLqJPzjAtV9ximA=;
	b=d+fOY4cdTWLHjltEPNGiWTHu+N6euulDN/fzdKzPEgrRDVysf8O3yfM/5Se6imai0FR3
	 oLnCvBi6fCIWhPabl7xL1wAukA3yECRs9VTO02P/J3J6pF05S5XoQsCVqog7qhGEwiukB
	 8BnCRKGTIzS6Xfbqso3QeaBl5uwaimwl99OTHOHQsyYwrEohCYRg4XO5mM9GVSQOYmGJB
	 nRS/5hzlRZZkKKdARnQP2G25Q5gfYs7HpPof+NK6KI24zw/wtISD2SMyEEnu7puUZ250x
	 4v2nGXfCCMOC+2vVCe3b1HyBejFwj6grfFvcNCXyFmT6JirUv1WQ69fY3hLiqpBbT4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnpMhEAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B1D606A31D
	for <linux-sunxi@lists.linux.dev>; Mon,  7 Dec 2026 06:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnpMhEAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F08B1F00A07;
	Mon,  7 Dec 2026 06:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796624034;
	bh=6D9w7rCSynqTrepScdZ2dWpp7TK7kLqJPzjAtV9ximA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZnpMhEAWz72nhkoIx/1wkDIgpwFnneh3XUYHy9Y0GuGc7YCCDtLXSqQmZ+Ppkp+ku
	 2+vYvDtHsOq2AickCQMWEh7iU4MAouxKfVVvXHzsshiyPA/f8RSTMUx1jWUal0Xz1k
	 xOgJbsxamXLSvjNN4PP4l8XFe1JphAUpqNJtK741Z8/1O7zAdNUqS6GwnupjugFs+p
	 g+a6qWw4UX6/tNx7b1onx6v7RskHcLmYqwlPRbM1+sFJW3IiJW5FZPN0VvDWASbcOz
	 XPcZ5VxuCa04yoxgKXGglPQDWz++jPiFNZbxp/4aPo2K84svmkyhK1VYpHlawwlNRX
	 ZY1JREKSsmt/g==
Message-ID: <sashiko-outbox-253387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
References: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:13:53 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: xpowers: signed left-shift UB in
  acx00_ephy_tx_trim()
--

commit 6a2453c1f6cd415a4906ecbdf907b3d9db8e1feb
Author: James Hilliard <james.hilliard1@gmail.com>

net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300

This commit drops the +3 TX trim offset on AC300 and adds a helper to
decode the four-bit trim fuse as signed and clamp out-of-range values to
+7 on both AC200 and AC300.

> diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/ac=
x00.c
> index cee6c7ff0278e..5fbf384710134 100644
> --- a/drivers/net/phy/xpowers/acx00.c
> +++ b/drivers/net/phy/xpowers/acx00.c

[ ... ]

> @@ -93,6 +95,24 @@ struct acx00_ephy_priv {
>  	bool xmii_rx_clock_inverted;
>  };
> =20
> +s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8 o=
ffset)
> +{
> +	s8 factory =3D FIELD_GET_SIGNED(ACX00_EPHY_CONFIG_CALIBRATION_MASK, fus=
e);

[Severity: Medium]
Can FIELD_GET_SIGNED() trigger a signed left-shift overflow here?

FIELD_GET_SIGNED() casts reg to a signed long long before shifting it left
by __builtin_clzll(mask):

include/linux/bitfield.h:FIELD_GET_SIGNED() {
    ...
		 ((__signed_scalar_typeof(mask))			\
		  (((long long)(reg) << __builtin_clzll(mask)) >>	\
		   (__builtin_clzll(mask) + __builtin_ctzll(mask))));	\
    ...
}

With the four-bit ACX00_EPHY_CONFIG_CALIBRATION_MASK, the shift count is
60, so any fuse value >=3D 8 overflows the signed left shift.  On AC300,
acx00_ephy_init_package() passes the full configuration word with BIT(8)
set to ac300_ephy_ctl_create() -> acx00_ephy_tx_trim().

With CONFIG_UBSAN_SHIFT enabled, this triggers a UBSAN shift-out-of-bounds
warning (or a trap under CONFIG_UBSAN_TRAP) on every AC300 PHY probe.

Using sign_extend32(FIELD_GET(ACX00_EPHY_CONFIG_CALIBRATION_MASK, fuse), 3)
here, or fixing FIELD_GET_SIGNED() to shift an unsigned long long before
casting to signed, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-submit-acx=
00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com?part=3D1
