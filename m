Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185524;
	b=Ltl30qqSyuYawyxMkk8KfjbA42dSta/OHhaski6o18XSBYcqUaibAyLXari1Ecv9tbel
	 CMTvjHyLPWjvacGlJtOoAiM7QQVavEJNADjQR3zDQQRWgkA5DboXgwnsGjHh+dQRKyXm9
	 KMjEhlrolGC1veHdt+KpKmYhA4mtwqwPbYZb1Z9M/ALed0iWQu4VCoB22E1qdypwgmPF6
	 tOKwsej+y992OVJte4onHtFmIS1YrrMCZZP/iHMsNgKw1vOtbtNOP32e33fS4bZ3kkV/8
	 jaIEee71AtkbKCp1KhoYrJSQgV8flsn5yfK3Vobti/nbTyeev90JWqWrfrqpPTvLYeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tQwQD4gQvQXgaQj/+dGDX8GXIHr7UKav07B0C2q8YY0=;
	b=GJnJLPKA/fP9Tu6ijIUgQ5uijb3BNDqZHECd1h6vfpBhluiCZU2r8HTEtVWKbA6olBmN
	 z5WxvlJjpH8vuUDRrW04tn25PzqE8bSkYBwXnnQyB0zFn7UeD91VR9+RgmBS5dnxmA1nE
	 qX+C4hlQ7UElY3XoFYHJJTmeMujEBF+SCI+ud2xzNzlZxxB4SOQRi6VrHUpTKIrcY/8Hk
	 QlM06nvZ0PW9MGDLbbPurofdWzuXgRQJIyG1CFXqLoxc8CZyMFfZO/A+R/6cn/rmQW9/w
	 I9TwbQnG5RxZIZnr4VmoKvtwhg0lay7M9skavXRtqVus10HxfW1DEOFGs4RPbIy4mzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyIaniuA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CAF606A31A
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 07:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyIaniuA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9C31F000D9;
	Fri, 25 Dec 2026 07:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185523;
	bh=tQwQD4gQvQXgaQj/+dGDX8GXIHr7UKav07B0C2q8YY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WyIaniuASOdi38bVY/FrGktni5z8C6dbKTtjmOLl5OcZZy3qaKvq12ZDpzcQqpA/e
	 kqy493gqiS6eciZelfAvK2CJgJaX+UxkV8RJMEbDJ33/JZVdtQF+6TC5VLABWVWyB0
	 iEniXWk/SgdFAGG9SU1PeiBFgJ3RAyJkKz4QAcclGwFw1R1NniZZhfKpNikEgVhHal
	 cJZlWKUuZGBpObndsKxXBhyqyGr1tBg/RuY6JgMhFhfmLxG5WFcKWcHjYHwppEUEpG
	 E2Lz64snS5OszGO2SJNbSouticAhNNNn2D1DMzdISunYUKCJd0o8EYT15TCrY7p2p/
	 X+5ZDXhLJJ8yg==
Message-ID: <sashiko-outbox-288033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] media: stm32: csi: power off on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-sunxi@lists.linux.dev, media-ci@linuxtv.org
In-Reply-To: <20261225074749.299670-3-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
 <20261225074749.299670-3-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 07:58:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: stm32: csi: power off before IRQ teardown in
  stm32_csi_remove()
--

commit ec040f95c8be6aa5d68930236dd25d701fbaf066
Author: Cong Nguyen <congnt264@gmail.com>

media: stm32: csi: power off on remove

This commit updates stm32_csi_remove() to call stm32_csi_runtime_suspend()
and mark the device as runtime suspended if it is still runtime active when
the driver is removed.

> diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/=
platform/st/stm32/stm32-csi.c
> index 774957c7f0bac..1c00f176d4482 100644
> --- a/drivers/media/platform/st/stm32/stm32-csi.c
> +++ b/drivers/media/platform/st/stm32/stm32-csi.c
> @@ -1127,6 +1127,11 @@ static void stm32_csi_remove(struct platform_devic=
e *pdev)
>  	v4l2_async_unregister_subdev(&csidev->sd);
> =20
>  	pm_runtime_disable(&pdev->dev);
> +
> +	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
> +		stm32_csi_runtime_suspend(&pdev->dev);
> +		pm_runtime_set_suspended(&pdev->dev);
> +	}
>  }
> =20
>  static struct platform_driver stm32_csi_driver =3D {

[Severity: Medium]
Can calling stm32_csi_runtime_suspend() here turn off clocks and regulators
while stm32_csi_irq_thread() is still active?

stm32_csi_get_resources() registers stm32_csi_irq_thread() with
devm_request_threaded_irq(), so free_irq() does not run until
devres_release_all() executes after stm32_csi_remove() returns.

If the driver is unbound while streaming is active,
v4l2_async_unregister_subdev() does not stop the stream or mask CSI
interrupts, leaving stm32_csi_irq_thread() able to access registers after
the clocks and regulators have been disabled:

CPU0                              CPU1
stm32_csi_remove()
  pm_runtime_disable()
  stm32_csi_runtime_suspend()
    clk_bulk_disable_unprepare()
    regulator_bulk_disable()
                                  stm32_csi_irq_thread()
                                    readl_relaxed(... + STM32_CSI_SR0)
                                      <-- unclocked/unpowered MMIO
device_unbind_cleanup()
  devres_release_all()
    free_irq()

Unclocked MMIO accesses to STM32_CSI_SR0/SR1 and STM32_CSI_FCR0/FCR1 can
trigger a bus fault, SError abort, or SoC bus hang.  Quiescing the CSI
hardware and disabling or freeing the IRQ before calling
stm32_csi_runtime_suspend() would avoid this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225074749.2996=
70-1-congnt264@gmail.com?part=3D2
