Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762874;
	b=oq5uyCk0X+pQoF1CJzJSmbPyihbhmAGNK12bqfLvyn/4t61qP5e/3WwsCPlx3C2FOFmP
	 PRlL7hPlcBZptvQZqtuK5t1YFOQX8wECaU/66DNvBzUm5gAEE6vlNAdqSWr9wPgKtyIwT
	 m/hu5YKYTj7D8iYxrzpK+/e6MzYl3T+XO3zu7HhN/1XXh99MkCQWHF/ZNd5fzgMGX6CTd
	 i+WZnQoxMw0hrMtStq5NEPSyYRtbLePQkjagLgoJvauHMulXd17iLTx28Zhf1yV7ZdSnQ
	 /DnhyHNdcgmt/LKejtvkaMvh4io1nYq/fTrlnhbF/1TK3Im0SqrIx0K0N0dk3cDGIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MPSQiPKHwWYIQOZPjDvpxfnWfKypFwxqRcdyinpUmlM=;
	b=V0Hnvr483ZbhrZkA+pD7wvMIls30C2miuRAr9r7V6+HAgtXC6eBS1/GamRyWbS9Uo9ai
	 c3kvvRlcL6Uzp3c04K0aDKNYsoaDiXOHfotewNsIk+ARwBuYqnaz7hhlC6F+SPJNyEPMv
	 H/BhU2urdhqI3n0Pt2uoqevYTTvHECm23r/vL83412kzz3tgFP7UGJ6FY2qsYnscNYbjk
	 iIcKzSkWj9WFluJPoH9VZnWPo69UrAhNizMiu67/KXN1hhpEfWONeD4v86XCRqYezIHS1
	 Ieu26F7tzGy62CIs0qY5E+URjP+O8+x9I2Z5bgCHk6jmQGrhcNwEG/Ra0QvqbNTyZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMACIkZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A38606A68A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMACIkZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813941F000DC;
	Sun, 20 Dec 2026 10:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762873;
	bh=MPSQiPKHwWYIQOZPjDvpxfnWfKypFwxqRcdyinpUmlM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mMACIkZ0XIX6rrIsPIWkHdfrRTNnUm1pNJb8O5vqTunKJf/TcrIbj4AOh0PlmWOgD
	 /SiDKH1nyc7MBBz6IQTTGOgIQKea0xwyx752Zm9UXb0bwk5tVgwR8Fj3Ate3t1LLy1
	 Dx9musvvdNpITDFcBdKEcyrNa4QBG2axOG7Avk67FXgTj8jfI84OEtaDqX+NDz3NkT
	 f7bw1l2+9afhb+cH+XT1ebVXpISRm4FC3Si5N9HEU/+eS58hl8L1kpa3nu7fXZgYK4
	 XMoyXk5SWsjubng1CEtOJe4dBICqta/mYwgUN/mviuU1eNTIpT1caYnbzokIw0mT+T
	 woSi/5fyRPuyw==
Message-ID: <sashiko-outbox-280263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: sunxi: mc_smp: Use readl_poll_timeout_atomic()
 under boot_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261220102556.4082589-1-runyu.xiao@seu.edu.cn>
References: <20261220102556.4082589-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 10:34:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: sunxi: 100 ms IRQ-disabled busy-wait in
  sunxi_mc_smp_cpu_kill()
--

commit 4bf32890ac910c897f8771409b9b82753b4b41dd
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

ARM: sunxi: mc_smp: Use readl_poll_timeout_atomic() under boot_lock

This commit replaces readl_poll_timeout() with readl_poll_timeout_atomic() =
in
sunxi_mc_smp_cpu_kill() when polling for cluster L2 WFI while boot_lock is
held.

> diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
> index 277f6aa8e6c25..084551aa08ae0 100644
> --- a/arch/arm/mach-sunxi/mc_smp.c
> +++ b/arch/arm/mach-sunxi/mc_smp.c
> @@ -581,9 +581,9 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
>  		goto out;
> =20
>  	/* wait for cluster L2 WFI */
> -	ret =3D readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
> -				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
> -				 POLL_USEC, TIMEOUT_USEC);
> +	ret =3D readl_poll_timeout_atomic(cpucfg_base + CPUCFG_CX_STATUS(cluste=
r),
> +					reg, reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
> +					POLL_USEC, TIMEOUT_USEC);
>  	if (ret) {
>  		/*
>  		 * Ignore timeout on the cluster. Leaving the cluster on

[Severity: Medium]
Does switching to readl_poll_timeout_atomic() here busy-wait for up to 100 =
ms
with interrupts disabled?

TIMEOUT_USEC is 100000 (100 ms) and boot_lock is held via spin_lock_irq().
If CPUCFG_CX_STATUS_STANDBYWFIL2 is slow to assert or hits the non-fatal
timeout handled below, the killing CPU spins in udelay() for up to 100 ms,
stalling local interrupts, timer ticks, and cross-CPU IPIs.

sunxi_mc_smp_cpu_kill() already drops boot_lock around usleep_range() earli=
er
when waiting for core WFI.  Could this drop boot_lock around
readl_poll_timeout() and recheck sunxi_mc_smp_cluster_is_down(cluster) after
reacquiring it before calling sunxi_cluster_powerdown(cluster)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220102556.4082=
589-1-runyu.xiao@seu.edu.cn?part=3D1
