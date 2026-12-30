Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596446;
	b=ybpWrnk+IOuo56ATq6lWsHqMMxp4VIZnjaE+S/CBNgeqB06fiU5mwJtnDytk56k743/H
	 QXmdcFn9JOsfJ11uvvKOyluL/Wzgvbe6TkJChxncAwtdUxprCtksyYdrKIqnVj1X8W+WO
	 /3dGQsXIh3CzZq6WWAkmKHUv+mQ/cweW7RjfEHUx2eP+XvAMyH/cRVrL9drpAu92uOU1d
	 B8zhk7f6zeHIOdGBu6BTZ1Pls/IHYkR11MLjkQhx2O7EsmcU5jdXq/Uctncl8WjVSsGuf
	 F9WhQn8T6GsVTqOpIoT2v1drkySDxn2Ufx38PyDY+PD3+xNhy7sjNpbVE49pkGxkCZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0iKDL95nDwdamVoeU4y3wd4okGdENclByDYZD+CKpxk=;
	b=hZWSO/Rk0bedWkSoBYPfBOolgQFJP2x95zgLPs+b8VdpS//ufvkxNTzZs6jKgkCqrE1w
	 B8P2V0fVLi+L/Su+ywBmbuXWGAzvLJREimyieKisxD5fGxsUivAvNRgJBqr/XoTTYZJNJ
	 mYJqp9YzVIXm5pFLDwgz65sMkW38UYX4LKg3Lpri5KITiJkBWlme323GCVADVIKreSyhO
	 x1qGvv1K6sJUSgpJBXAGVju2WiGEFFupmCSqIwKYVz87iEvRvwAxBmak9kgXqeFBmuqmT
	 40De7HKWF84/zzd0bB10hZlD4vB+n2++ltZ39RTmvZ86sGIQbzVlrBuvxpJ9waKaA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUCOaGea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D977606A31F
	for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 02:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUCOaGea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2F51F000D9;
	Wed, 30 Dec 2026 02:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596445;
	bh=0iKDL95nDwdamVoeU4y3wd4okGdENclByDYZD+CKpxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUCOaGeaJdgpaA/n+DwAm6kyxDlP7uJkb1gidcPgtRglCTaRIra+bpUh8CXcM3k1D
	 damOFq3FtI4YJZ169I/X9yjjnCKZFHt1+qHMCO5TCDVlgGaAdzecO1C3z7AMbvQehZ
	 NaaJRJTOBqHE0dXFXjZe3mrmpX7iWHPBlieXXLcVnDmUXYMzR3hapDiX8PHNAjWiye
	 U0PZ7ITI+67qzLddymEtYwr7xQwdC0bFPqlxTkrKX8sYItUQN9qiFyHmhsyCaGsD6x
	 rgcSlh/rlGekrKFXyncHURz3y/xTvhWuH9vdQbvuqpS1FeKkCcKxNxzOQqMnnqSotF
	 7a1BOyKW1IhEw==
Message-ID: <sashiko-outbox-292248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iommu/sun50i: Restore the registers after system
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261230015403.2105669-3-leow149@lucidmail.xyz>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz>
 <20261230015403.2105669-3-leow149@lucidmail.xyz>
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
Date: Wed, 30 Dec 2026 02:07:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iommu/sun50i: double disable after failed resume_early in PM
  callbacks
- [Medium] iommu/sun50i: sun50i_iommu_irq() races with clock gate in
  suspend_late
- [Medium] iommu/sun50i: TLB flush callbacks access clock-gated IOMMU
  during suspend
- [Medium] iommu/sun50i: suspend_late disables translation while cedrus
  still runs DMA
--

commit 7327ace555cba64d0dc690f1c0310f01949501cf
Author: Leonard Widler <leow149@lucidmail.xyz>

iommu/sun50i: Restore the registers after system suspend

This commit adds late suspend and early resume PM callbacks to the sun50i
IOMMU driver to disable the IOMMU during system suspend and re-enable it on
resume.

> diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
> index 14579ae6fec3c..2d0ace757cfa0 100644
> --- a/drivers/iommu/sun50i-iommu.c
> +++ b/drivers/iommu/sun50i-iommu.c
> @@ -1086,10 +1086,45 @@ static const struct of_device_id sun50i_iommu_dt[=
] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, sun50i_iommu_dt);
> =20
> +static bool sun50i_iommu_is_enabled(struct sun50i_iommu *iommu)
> +{
> +	return iommu->domain && iommu->domain !=3D &sun50i_iommu_identity_domai=
n;
> +}
> +
> +/*
> + * The registers may be lost in system suspend. The masters are suspende=
d in the
> + * normal phase, so use the late and early ones.
> + */

[Severity: Medium]
Are all sun50i-iommu masters actually suspended in the normal suspend phase?

On H6 and H616, the video engine (cedrus) is attached to sun50i-iommu, but
cedrus_dev_pm_ops only sets runtime PM ops and has no system-sleep suspend
callback.  During an active V4L2 stream, cedrus_start_streaming() holds a
runtime PM reference, so cedrus stays active across normal dpm_suspend() and
cedrus_irq() continues scheduling queued decode jobs on the non-freezable
system workqueue.

Clearing IOMMU_ENABLE_REG and asserting reset in sun50i_iommu_suspend_late()
then removes translation out from under active DMA, risking untranslated
physical DMA accesses or stalling the video engine.

> +static int sun50i_iommu_suspend_late(struct device *dev)
> +{
> +	struct sun50i_iommu *iommu =3D dev_get_drvdata(dev);
> +
> +	if (sun50i_iommu_is_enabled(iommu))
> +		sun50i_iommu_disable(iommu);
> +
> +	return 0;
> +}

[Severity: Medium]
Can sun50i_iommu_irq() access the IOMMU registers after sun50i_iommu_disabl=
e()
gates the clock and asserts reset?

dpm_suspend_late() runs before suspend_device_irqs(), and sun50i_iommu_disa=
ble()
neither masks IOMMU_INT_ENABLE_REG nor calls disable_irq() or synchronize_i=
rq().

CPU0                            CPU1 (<hardirq>)
sun50i_iommu_suspend_late()
  sun50i_iommu_disable()
    spin_lock_irqsave(...)
    iommu_write(..., 0)
                                sun50i_iommu_irq()
                                  spin_lock(...)  (waits)
    spin_unlock_irqrestore(...)
    clk_disable_unprepare()
    reset_control_assert()
                                  iommu_read(IOMMU_INT_STA_REG) <-- gated

The same window opens on resume between resume_device_irqs() and
sun50i_iommu_resume_early().  Touching MMIO registers while the IOMMU is
clock-gated and held in reset risks a bus hang, SError, or IRQ lockup.

[Severity: Medium]
What stops TLB flush callbacks from touching the IOMMU while it is suspende=
d?

sun50i_iommu_disable() gates iommu->clk and asserts iommu->reset while
sun50i_domain->iommu remains populated, and neither
sun50i_iommu_flush_iotlb_all() nor sun50i_iommu_iotlb_sync_map() checks a
locked hardware-enabled flag.  In DMA-FQ mode (such as with iommu.strict=3D=
0),
a DMA unmap before or during normal suspend arms cookie->fq_timer, which is
not stopped before dpm_suspend_late() and can fire fq_flush_timeout() in
softirq after the clock is gated.

Writing IOMMU_TLB_FLUSH_REG and polling in readl_poll_timeout_atomic() on a
clock-gated, reset-asserted IOMMU risks a bus hang, SError, or
multi-millisecond atomic timeout stalls.  Tracking enabled state under
iommu->iommu_lock and skipping flushes while disabled would avoid this, sin=
ce
sun50i_iommu_enable() already flushes the full TLB on resume.

> +
> +static int sun50i_iommu_resume_early(struct device *dev)
> +{
> +	struct sun50i_iommu *iommu =3D dev_get_drvdata(dev);
> +
> +	if (!sun50i_iommu_is_enabled(iommu))
> +		return 0;
> +
> +	return sun50i_iommu_enable(iommu);
> +}

[Severity: Medium]
If sun50i_iommu_enable() fails during resume_early, will the next suspend c=
all
sun50i_iommu_disable() a second time?

When sun50i_iommu_enable() fails (for example, if sun50i_iommu_flush_all_tl=
b()
times out), it unwinds clk_disable_unprepare() and reset_control_assert().
device_resume_early() logs the error, clears dev->power.is_late_suspended, =
and
continues resuming while iommu->domain stays set, so sun50i_iommu_is_enable=
d()
still returns true.

On the next sun50i_iommu_suspend_late() or domain detach,
sun50i_iommu_disable() runs again against the already gated and reset
hardware, writing IOMMU_ENABLE_REG and IOMMU_TTB_REG while clock-gated and
underflowing the clock prepare/enable refcounts in clk_disable_unprepare().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230015403.2105=
669-1-leow149@lucidmail.xyz?part=3D2
