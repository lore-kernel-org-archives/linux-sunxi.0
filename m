Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902837;
	b=Gtp2+gA4kcegFAb68j7wi74GfpjybvL2X/N/hfUeJm9ldWylXXeS/UP8i0rt+zcQ1aez
	 iCaHq/1OI+0Y2/4Cr/DenG8agh+X+p1fCwov/+/Ih145bErSRRX8USP+RyUnutoAeIOLJ
	 Kdx6njUE8zipFVdXQXKruWTwwOlGKroYEEWiU4iLzyHJfXQIucIK3i3/MmBfGNT/U1M+A
	 dd4RH0UON269r7nfm5RBDtxPMxbajFFqHUKiPjsS9u2go3fUEhf0eSH2OtkcaQhuAvHf+
	 mVVKkN2sgtWK72JLt3pHxAvCk9GxDFiweEJs5snt4RtfEDT9tD0MHj+TpTRVC5pwRiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9ny/QXZW0zxM952TpXrgXL/ASmJxzD/wExJpsjz/6k=;
	b=HE3DGcf1EmITBS2NfMelhTTjB9uG6D9V8h47ZNXtwTgA/AxaZ92TYa2Nwa5Uzbcbh8O3
	 9yoa8s7LiMTzlfiCrGOyBWn0RCFGhhdpVSLf1WJPSOsn20FlJHzzqb99IS0Ur4NT682V/
	 BVSqfaubfjNvuzEQGFjp6vTjZY1Mj1INQxO8lajIgcYqXeBVplMWpRXS8bI+bf4ydR6mr
	 F72832pCl/P2Rlw2hJllnvIADcLIFspJnc9d0UvgrPnZ16mr8kt8cBKYUzbjo0Mu166DD
	 Ez+2nS6ZXq0LgfaF9HCtO7Myw9y1dYGDHv1m1tssNxRe2YomqjdBx1eHFkn0IKIKkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZsmTJRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2E4606A31A;
	Thu, 10 Dec 2026 11:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZsmTJRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005641F00936;
	Thu, 10 Dec 2026 11:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902837;
	bh=j9ny/QXZW0zxM952TpXrgXL/ASmJxzD/wExJpsjz/6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZsmTJRB2jgH341wMW4LjhburtMJfk65CdXQh3suo//LzWcdS5CX4eAYe/9YKXS6M
	 3AYo2KCzFkKh8tmGxq6MF/IcawWvHI5jStpJir9HjTZVzZe3ylaSwdiMLtNFjs3B97
	 fY1PYdmRq+uiIfLDwPEDyoX3DrKSmwpQf+BiurjT1pc2QgsTayQw8fB7HmuoDJ83Nc
	 0qywF2xn1Gm45FV40j7AEsDj/rolP0cFyH/kbdt8AJ4JBnHh9ZxFxcK85/mNZOKDaO
	 rqNt8AzoZyrUVTCUvhUqaqDmhAlPO8v36P2iQNSMpGR0137QqAdk5/K/81qV5xMu3o
	 +OQN/0lipRugQ==
Message-ID: <sashiko-outbox-260930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset
 on A733
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:40:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] phy: sun4i-usb: missing readback flush in
  sun4i_usb_phy_clear_hci_phy_ctl()
- [Low] phy: sun4i-usb: duplicated REG_HCI_PHY_CTL clear in
  sun4i_usb_phy_init()
--

commit f2b5411e7f34297565fb017dd000e04fb3238241
Author: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

phy: sun4i-usb: clear SIDDQ before the PHY reset on A733

This commit extracts the REG_HCI_PHY_CTL clearing logic into a helper
and adds a siddq_before_reset flag for the A733 so SIDDQ is cleared
before deasserting the PHY reset.

> diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinne=
r/phy-sun4i-usb.c
> index e2fbf8ccf99e1..c918085a92816 100644
> --- a/drivers/phy/allwinner/phy-sun4i-usb.c
> +++ b/drivers/phy/allwinner/phy-sun4i-usb.c

[ ... ]

> @@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_ph=
y *phy, int enable)
>  	writel(reg_value, phy->pmu);
>  }
> =20
> +static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
> +{
> +	struct sun4i_usb_phy_data *data =3D to_sun4i_usb_phy_data(phy);
> +	u32 val;
> +
> +	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
> +		return;
> +
> +	val =3D readl(phy->pmu + REG_HCI_PHY_CTL);
> +	val &=3D ~data->cfg->hci_phy_ctl_clear;
> +	writel(val, phy->pmu + REG_HCI_PHY_CTL);
> +}
> +
>  static int sun4i_usb_phy_init(struct phy *_phy)
>  {
>  	struct sun4i_usb_phy *phy =3D phy_get_drvdata(_phy);
> @@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
>  		return ret;
>  	}
> =20
> +	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
> +	if (data->cfg->siddq_before_reset)
> +		sun4i_usb_phy_clear_hci_phy_ctl(phy);
> +
>  	ret =3D reset_control_deassert(phy->reset);
>  	if (ret) {
>  		clk_disable_unprepare(phy->clk2);

[Severity: Low]
Should sun4i_usb_phy_clear_hci_phy_ctl() read back REG_HCI_PHY_CTL after
the writel() to flush the posted write?

phy->pmu uses a posted Device-nGnRE mapping on arm64, while
reset_control_deassert() writes to the separate CCU peripheral.  Without
a readback, the CCU reset release is not ordered after the SIDDQ clear,
which can defeat the ordering siddq_before_reset is meant to enforce.

[ ... ]

> @@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
>  		clk_disable_unprepare(phy->clk2);
>  	}
> =20
> -	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
> -		val =3D readl(phy->pmu + REG_HCI_PHY_CTL);
> -		val &=3D ~data->cfg->hci_phy_ctl_clear;
> -		writel(val, phy->pmu + REG_HCI_PHY_CTL);
> -	}
> +	if (!data->cfg->siddq_before_reset)
> +		sun4i_usb_phy_clear_hci_phy_ctl(phy);
> =20
>  	if (data->cfg->siddq_in_base) {
>  		if (phy->index =3D=3D 0) {

[Severity: Low]
Can the needs_phy2_siddq block just above this in sun4i_usb_phy_init()
also call sun4i_usb_phy_clear_hci_phy_ctl(phy2)?  It open-codes the same
REG_HCI_PHY_CTL read-modify-write, so reusing the helper would keep both
sites in sync if the helper changes (for example, to add a readback).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210112557.3696=
0-1-vinicius.eduardo.pedrosa@gmail.com?part=3D2
