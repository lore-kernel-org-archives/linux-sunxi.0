Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813878;
	b=AuC1v48locks4JQiQxigg74zpdhu24d+UtkRF3AqOT4Fe7KoK35u9PN1Bqq/8dqulvNN
	 JlJs86tc4lHHbldHZuV+9SqvWYHDZ3BWQeqAgAN272a25oYj16Nt/yXkbtpILjh/P95DF
	 VMeBJcs96O57ON2/eKapCFuYTLtA8BFhk85vSF60v5HFhKqKp7krDdCjXNzw998IvFvSi
	 sQNs2oSXgoC9SiFsZbgM3P6U4SUjyGm0wOA3h5wJ853bsoO5A6SE19lWuEcceLfWGjYh1
	 L39X7Z5dICjqWAtdmp8a4Qo8J9Cd56ID8WIsOBqd6JGOLU9yB3C0Z91vWZ8kcJT0Ggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FKVP2LP2Xz0tloj/YaWVMH1lAViDlVMBqywpsBEPBxM=;
	b=BdynYhjKXq8/rsmMr+NSOJJYxY1qAc7dqXIv1X5yRWnf8LY7PCRnLKZjxW7sqLLWQV1o
	 m57BQOLazzln4yuQQVvODYbxLMmREWb/kk2HfFjhsyVuTtkCWNe7fJTUhZyNwurYcBD6K
	 PsQPEA5nVhA8sWWScrg7sYz5r9+taTAx34yVMQ1ZQBayBQFwYgegRLt07G6f0jgGVzUAR
	 xWYaygbkJ3oXVGbkAUjM7mmo2AlhoSsExCb1c2ib1/mlZP8B3n7bJG2N49cLn4RacmOLu
	 lZ3Cl0t21J57rGZL3oTnbWx9Z9Lrnwhn7Jt6Z8groxmMDAH5nmGDD0tMCMLqlxTancQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vyk25MUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A733606A31D;
	Wed,  9 Dec 2026 10:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vyk25MUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8188B1F0092B;
	Wed,  9 Dec 2026 10:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813877;
	bh=FKVP2LP2Xz0tloj/YaWVMH1lAViDlVMBqywpsBEPBxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vyk25MUPaATtSPxxcWbB28hj94h1qioT59D2r3DMTxGjY0mBGsY97ZgDhAtCuDs7Q
	 0M28/i2Q9EGZMQljRTe9YjrV8jghmCr74Gvhng2csTaVtLRvSq+EDMAhJ4BXb+L3SF
	 E0dVvFa79nnECeKpHtFqZFrweEfJjIgAmNSvZ/WXEJKn/cJk5q29UWq5D+vg9Pj8yO
	 QQckN/SeN5a8s9KCKI5tWh13RD4GHFQLu1AKJ6GhtScF3Z/dgBtj59FHM5Qeza6EWw
	 kW/gpiWs8ep1l6IfPy+2njY4BzIsjsnwLtxH7ILFbyqITblzlnMOq/kT3oIK1mo8lD
	 JLsfIgfbBa9fg==
Message-ID: <sashiko-outbox-258558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset
 on A733
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Pedrosa" <vinicius.eduardo.pedrosa@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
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
Date: Wed, 09 Dec 2026 10:57:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: sun4i-usb: missing readback flush in
  sun4i_usb_phy_clear_hci_phy_ctl()
--

commit bc1d0196d5da76c41fa5bf73dbab365a7864cbbd
Author: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

phy: sun4i-usb: clear SIDDQ before the PHY reset on A733

This commit adds a siddq_before_reset config flag and an A733-specific
configuration so sun4i_usb_phy_init() clears SIDDQ in REG_HCI_PHY_CTL
before deasserting the PHY reset on A733.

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

[Severity: Low]
Does sun4i_usb_phy_clear_hci_phy_ctl() need a readback of
REG_HCI_PHY_CTL before reset_control_deassert()?

phy->pmu is mapped with ioremap(), which uses posted Device-nGnRE writes
on arm64, whereas reset_control_deassert() -> ccu_reset_deassert()
writes to the separate CCU peripheral.

Without a readback of phy->pmu + REG_HCI_PHY_CTL to flush the posted
write, the CCU reset release is not ordered after clearing
PHY_CTL_SIDDQ.  If the write is still buffered in the interconnect, the
PHY can come out of reset with SIDDQ still set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209104025.8420=
1-1-vinicius.eduardo.pedrosa@gmail.com?part=3D2
