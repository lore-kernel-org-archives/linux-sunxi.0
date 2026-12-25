Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186047;
	b=GwgjcY+59qWvy51n7TqygGzvLlO9nYgg/VBx/6aLkZoU22tisePPhOKYAgGjJfru9T4F
	 FqH61JMEvqpCEyOC+PPeYDXNb2QeJfmVTwO2RvLhxaZILrUm2iSIu0xRydoTPrIQr7lPq
	 9VgKR0WaCYb9dMBn2UBH3pd0JbQ3y72XqW09C+NgjH1x31e5kjWp5R6rUCK8Eni1EJFzz
	 5CFALci4g9HuUOA9r4QY9MV5bFsDfmI+X1hr1BwZmyMLlEnhqwQMu9fg3RsyWvtHitZet
	 RU1oFGnPjJEvLnQOk3IyFbGiiKwzI4jH6BjXpwa26ougkVyHjyXWOdyYHqOcRvILXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y2XuWEUxtHeqXnvw2EawWet64uUatYW9xc8lUg4HeYQ=;
	b=EV+SEUr6MGma11QrI5+6H80q6ORkwtW0y4HvpdKNSBUyiPMbk3uie/0EfsRphYIqUtS8
	 N/uO52hfE2uEVIPpOzEqhad43IZOWybOfsAsSmdVWF1+EQ7a0BY+m4de1IdDt2utMP9kO
	 EUjh9BW5OZydOjIcr1C4UMv20OZ9UspJKhtTaWhPLss+FDZ9xavet1s8+Z4Xv9x3W1oqC
	 uPP4dxTqf07/Mz/QN9omTYIBQo6PR3Vyxxc6DDbR88yOAvC7PafNf2sjOu7pzHkM+6Vmd
	 Ku/p8o71AsvobjsRYpa9+Y5o5mbkncakJ7ximeF0Yj+YwQQb6eX3cTyT0Vbvgs6b/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl3CE6Bv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332EC606A31F
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 08:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dl3CE6Bv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE071F000D9;
	Fri, 25 Dec 2026 08:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186046;
	bh=y2XuWEUxtHeqXnvw2EawWet64uUatYW9xc8lUg4HeYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dl3CE6BvOHi31swOuAJz03iQgxabh4fkFXR7Gc3WTRgXc8jrZL57bdwlEn0F7XuJc
	 9cEZSdwbXsz1FpSWuRUIkCQBLOEAn3+mGuVahNehudqiweA46AkuHGtGoISuZaLQEk
	 AT3EA1kPdf2dJI3nlWhVlT5ygRLwbZKDC8avOXd6eANRGJkgo6687MXgVAaqABdMFW
	 FUFPoYRBPKy3zy7QzrsKI5Sf7IacaH23KEmMY9huyvGUJd6oo5myN0pPsODnQCfhFM
	 fYMzeJLjsMqiJx9/U1GGYl2Gx1pePIdKp5+/loIYKuv8cid4bwdXU3WhHEB32uuhUN
	 83gWyHs3oaPOA==
Message-ID: <sashiko-outbox-288043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] media: cadence: csi2rx: power off on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-sunxi@lists.linux.dev, media-ci@linuxtv.org
In-Reply-To: <20261225074749.299670-8-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
 <20261225074749.299670-8-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 08:07:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: csi2rx: csi2rx_remove() suspends clocks before
  error_irq is freed
--

commit 65a166651857924920ec80800e7819e3fd549398
Author: Cong Nguyen <congnt264@gmail.com>

media: cadence: csi2rx: power off on remove

This commit powers off the CSI2RX controller in csi2rx_remove() by calling
csi2rx_runtime_suspend() and marking the device runtime suspended when it is
still runtime active.

> diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media=
/platform/cadence/cdns-csi2rx.c
> index 733ee3da8333f..e575ecd4bf8f0 100644
> --- a/drivers/media/platform/cadence/cdns-csi2rx.c
> +++ b/drivers/media/platform/cadence/cdns-csi2rx.c
> @@ -1092,6 +1092,12 @@ static void csi2rx_remove(struct platform_device *=
pdev)
>  	v4l2_subdev_cleanup(&csi2rx->subdev);
>  	media_entity_cleanup(&csi2rx->subdev.entity);
>  	pm_runtime_disable(csi2rx->dev);
> +
> +	if (!pm_runtime_status_suspended(csi2rx->dev)) {
> +		csi2rx_runtime_suspend(csi2rx->dev);
> +		pm_runtime_set_suspended(csi2rx->dev);
> +	}

[Severity: Medium]
Can csi2rx_runtime_suspend() gate p_clk and assert resets while
csi2rx->error_irq is still active?

csi2rx_probe() registers csi2rx_irq_handler() with devm_request_irq(), so
the IRQ is only freed by devres_release_all() after csi2rx_remove() returns.
If the device is unbound while streaming, CSI2RX_ERROR_IRQS_MASK_REG stays
unmasked while csi2rx_runtime_suspend() disables p_clk:

CPU0                                CPU1
csi2rx_remove()
  csi2rx_runtime_suspend()
    clk_disable_unprepare(p_clk)
                                    csi2rx_irq_handler()
                                      readl(CSI2RX_ERROR_IRQS_REG)
                                        <-- unclocked MMIO access
devres_release_all()
  free_irq()

Accessing the APB registers with p_clk gated or p_rst asserted hangs the bus
or triggers a fatal SError on SoCs such as TI K3, where error_irq is
level-triggered and no resets are present.

Masking the error interrupts and freeing or disabling csi2rx->error_irq
before csi2rx_runtime_suspend() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225074749.2996=
70-1-congnt264@gmail.com?part=3D7
