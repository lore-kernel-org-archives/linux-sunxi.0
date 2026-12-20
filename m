Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773502;
	b=KEacgdwa1PYb7u2oBGCIHpYXpKC8uFlC4S/8P96q9tCOyGGsDkVCG7Ohzm+3qOyQHKge
	 QdTj1rB+i6IGPgs5sI0HQvczEzaB61D3/hQkTLcDmlt92RliZ58bPawap3Jq1oi9XScmW
	 MIk5eD1A2v81hG2ihr5P2ymCt9fg7LHmBikntQQ5CwmoF3BnyBz8TlAVxQ9EfxUpNY5DI
	 eExopXDjglLwuC2Dqzy2z0xvzYMLrQMePps54M8My9jLNleA3xq/Jz3BtNqoZih8lYjfu
	 gZ5HRuva2tWFWJwKcr0CtEWdM87l/zTThod+wYl7eqsv+M0qVcM6w0pNt5qLcaQUj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f6ttksSeZvsryst7NIe9wogYJURyqr1qkC+gRiZ6wHY=;
	b=nWWQBuMoLTdJDfggz2rM8EH09llqBlkogy/VEgzV38iodKzzksdIsyvo7ejPKHQG/HtG
	 eu5Pf3eBZUEx5/HCcoxXvCufoX9Hfs4311F4ojmZ4c48lwwmV750DxLEo300Sp7YaV4KU
	 JHchK7aJCrrhcRXGA6fmhL+TjNEdJWTiYy3FLKVIedRtoO3FdjUQyXtU4xX0rQTto/hSK
	 9+fpX9DGPC1vEBOxxtnw1CPR+cI0F1HcmgZXVfCJ/6sxW1h1vOmDNgCQ8Nct4tdWfXHBl
	 4G1S3yHZZYCbynRK72cQmOxmhn6IzrvRY/5vrdJBBtERTmH+9rylpx7+JJLYx0CCItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ej3KFKQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B65606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 13:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ej3KFKQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50841F000D9;
	Sun, 20 Dec 2026 13:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773502;
	bh=f6ttksSeZvsryst7NIe9wogYJURyqr1qkC+gRiZ6wHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ej3KFKQcYb75A493zSIN+RgSGCX9ObHesooQ/GJkib8edVojCAE9JZBUMtdxKoSoj
	 mg35cRFCQPjOlB72wgVdt/kgKL6Dnv7e84iUwygyZGODmxBSSm1+/DmDB5RvWe2CFQ
	 98dBP1kR7T+KXiOw1tGnUyr/kmMPhICYqRLPVOnj45HnDyv6gGIfBMhNoPj6rtIhGK
	 FWMGnxcRLZETm+Q0AizrXouzEFnZUtyOnNEmd0Dl8Ap0FHDKTRL0aXb5tYkVNVjlRc
	 g6t54Se4XkqizuLDrjDM0DNQTxd560iBYhpQfocXxOOoPu61cwdfRVOkjyvRc7L6nB
	 HRcS+qw2EflsA==
Message-ID: <sashiko-outbox-280374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ARM: sunxi: mc_smp: Drop boot_lock while polling for
 cluster L2 WFI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261220132158.4162926-1-runyu.xiao@seu.edu.cn>
References: <20261220132158.4162926-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 13:31:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: sunxi: mc_smp: L2 WFI poll drops wall-clock timeout
  bound
- [Low] ARM: sunxi: mc_smp: trailing unchecked sleep in
  sunxi_mc_smp_cpu_kill()
--

commit fdd0ab0adf7d770598f4f1feb25cd5274717691e
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

ARM: sunxi: mc_smp: Drop boot_lock while polling for cluster L2 WFI

This commit replaces the readl_poll_timeout() wait for cluster L2 WFI in
sunxi_mc_smp_cpu_kill() with a polling loop that drops boot_lock around
usleep_range() and rechecks whether the cluster is still down after
reacquiring the lock.  It also removes the now-unused <linux/iopoll.h>
include.

> diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
> index 277f6aa8e6c25..7f4e2e5424f9f 100644
> --- a/arch/arm/mach-sunxi/mc_smp.c
> +++ b/arch/arm/mach-sunxi/mc_smp.c

[ ... ]

> @@ -581,17 +580,26 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
>  		goto out;
> =20
>  	/* wait for cluster L2 WFI */
> -	ret =3D readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
> -				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
> -				 POLL_USEC, TIMEOUT_USEC);
> -	if (ret) {
> +	for (tries =3D 0; tries < count; tries++) {
> +		reg =3D readl(cpucfg_base + CPUCFG_CX_STATUS(cluster));
> +		if (reg & CPUCFG_CX_STATUS_STANDBYWFIL2)
> +			break;
> +
> +		spin_unlock_irq(&boot_lock);
> +		usleep_range(POLL_USEC / 2, POLL_USEC);
> +		spin_lock_irq(&boot_lock);
> +
> +		if (!sunxi_mc_smp_cluster_is_down(cluster))
> +			goto out;
> +	}

[Severity: Medium]
Can replacing readl_poll_timeout() with a fixed count (1000) of
usleep_range(50, 100) iterations drop the 100 ms wall-clock timeout bound?

sunxi_mc_smp_cpu_kill() runs under _cpu_down() -> takedown_cpu() ->
cpuhp_bp_sync_dead() -> arch_cpuhp_cleanup_dead_cpu() with cpus_write_lock()
held.  Under scheduling delay, 1000 iterations can stretch an L2 WFI timeout
well past 100 ms and stall all cpus_read_lock() callers system-wide.

Waking near the 50 us lower bound also cuts the effective timeout in half to
50 ms, which can leave the cluster powered on prematurely.  Tracking a
ktime_t deadline with ktime_add_us(ktime_get(), TIMEOUT_USEC) would preserve
the 100 ms wall-clock bound.

> +
> +	if (tries >=3D count) {

[Severity: Low]
Does the final iteration perform an unchecked sleep before timing out?

When tries reaches count - 1 and CPUCFG_CX_STATUS_STANDBYWFIL2 is still
clear, the loop drops boot_lock, sleeps in usleep_range(), reacquires
boot_lock, and checks sunxi_mc_smp_cluster_is_down(), then falls into
tries >=3D count without re-reading CPUCFG_CX_STATUS(cluster).

If L2 WFI asserts during that last sleep, the transition is missed and the
cluster stays powered on; otherwise the trailing unlock, sleep, and relock
are dead work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220132158.4162=
926-1-runyu.xiao@seu.edu.cn?part=3D1
