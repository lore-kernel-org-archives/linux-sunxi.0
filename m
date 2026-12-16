Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447923;
	b=nGy07wphDmrO3c7ShKVcIan4zhqfg2YO5LG9muscpdCp3Y249wws4C3s3YHwvatbsent
	 oeSAnTDKMJW72FVZqtyIH6OTpbPvRihOjatNDx8jd3TyRfdKCUxyq/B07avZmMnrX30K8
	 6OSJDzDKBa4QzIVFKaCx4UuAHxYf6/T3S3eCrpgbWCQG4UjGfm4zMvt/ylAqYr9LBgqtU
	 6xXrAtcACnNXDy5NcZj4wNLQVEZLSLzBS6izF79X/ZdaLb1JBIxpf+1ymnQ5z8TPOsmpI
	 n9pAawQvP5Wrz4I0X7KEO0rP9wjBsF/dg7WoTdK3N0q960cybWGGK1B/gRQixCjTrGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rw0z5ZiJFOjdlzp6EiUsLwH1LnX29GYAtqGCyw7EpM8=;
	b=ETKP5NsrSpKqbL56Ifmu4HhRDUEgP4Yy7fwHZ3wVuPa8MvSiACnW7kyVZN4bw+42kY3r
	 p6fcpFm9wgDsIiHTIRsZwZcCluzsWtC7vSYv8sZMHqSEYiUzm62NyQbh2A7+U3Hswbl7z
	 5GKvAb2XDBDrObbf0WjlEtX0ceqeDiYii4G/tUhFsZP5NDtyW5TaHF6pRmcd0KJA3Np8C
	 rudUVf29qBXvB+RP7iOQukl0C/k7F1Mzjyd7ImjPqu04URIOQ6IDyT88FIRDWCIIYU9dt
	 MLZKUR1+3BYjOiaOkUz3fWcGY3yHFC+ONMG84yZCZS7fOnmXHzNOh+A8H0SY+02a/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUm+vFaf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F83606A31D
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 19:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUm+vFaf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722B61F00936;
	Wed, 16 Dec 2026 19:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447923;
	bh=Rw0z5ZiJFOjdlzp6EiUsLwH1LnX29GYAtqGCyw7EpM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jUm+vFafzZKPtr+ww/eJuhn5Bdz8LNItuKjt1aqhndJOYxg1YMK99cRFo85RhNnCa
	 pXuwmPaT9AMzuWuhJMWXG5VlMO5HhrP4wUbhCAwD36QHbnTlFOy/SNTcqZZuP4c6+T
	 SW/y9/60VtF88IoPQFllhpd26wzibtfw7xgMOAbVx+Q/8ND3D5Ui1kL1pvIBo8lH0M
	 a7CSCbjvgkVluz5QgcWwmHxb7ApKEHeRuikFQH5U/typmtefskv+qLLoOeObrJ0y1g
	 cHsfbCq+n4NXoLC55ezRd+dzca4FdvdFVg4d+IQr+ixpW+KbjswQhz8NwNe1XvnwEq
	 9ZKWMzzTv4CWQ==
Message-ID: <sashiko-outbox-273692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-sunxi@lists.linux.dev
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
 <20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com>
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
Date: Wed, 16 Dec 2026 19:05:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: stmmac: sun8i_dwmac_rx_status() fails to discard
  RDES0_SA_FILTER_FAIL
--

commit b089b8c61ae82996e7a720e7ed61adb9e2f2f270
Author: James Hilliard <james.hilliard1@gmail.com>

net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack

This commit enables RX error forwarding on dwmac-sun8i and adds a per-MAC
RX status decoder so frames with IP or transport checksum errors are
delivered to the stack with CHECKSUM_NONE instead of being dropped.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/=
net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index fdd0f53b41232..90acbec394d4b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -1086,6 +1083,83 @@ static const struct stmmac_ops sun8i_dwmac_ops =3D=
 {
>  	.set_mac_loopback =3D sun8i_dwmac_set_mac_loopback,
>  };
> =20
> +static void sun8i_dwmac_rx_error_stats(struct stmmac_extra_stats *x, u32=
 status)
> +{

[ ... ]

> +	if (status & RDES0_SA_FILTER_FAIL)
> +		x->sa_filter_fail++;

[ ... ]

> +}
> +
> +static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dm=
a_desc *p)
> +{
> +	const u32 csum_mask =3D RDES0_IPC_CSUM_ERROR | RDES0_PAYLOAD_CSUM_ERR;
> +	const u32 dma_errors =3D RDES0_DESCRIPTOR_ERROR | RDES0_OVERFLOW_ERROR;
> +	const u32 wire_errors =3D RDES0_CRC_ERROR | RDES0_MII_ERROR |
> +				RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION |
> +				RDES0_LENGTH_ERROR;

[ ... ]

> +	if (unlikely(status & (RDES0_ERROR_SUMMARY | wire_errors | dma_errors))=
) {
> +		sun8i_dwmac_rx_error_stats(x, status);
> +		if (status & dma_errors)
> +			return discard_frame;
> +		/* An unexplained error summary is not a checksum verdict. */
> +		if (!(status & wire_errors) &&
> +		    (!(status & RDES0_FRAME_TYPE) || !(status & csum_mask)))
> +			return discard_frame;
> +	}

[Severity: Low]
Should sun8i_dwmac_rx_status() discard frames when RDES0_SA_FILTER_FAIL
is set?

sun8i_dwmac_rx_error_stats() counts RDES0_SA_FILTER_FAIL in
x->sa_filter_fail, but RDES0_SA_FILTER_FAIL is omitted from dma_errors
and wire_errors.

When RDES0_SA_FILTER_FAIL is set alongside RDES0_FRAME_TYPE and a bit in
csum_mask, sun8i_dwmac_rx_status() increments x->sa_filter_fail and
falls through to return csum_none, delivering the frame to the stack
instead of returning discard_frame.

If hardware sets RDES0_SA_FILTER_FAIL without RDES0_ERROR_SUMMARY, the
error block is skipped altogether, bypassing both x->sa_filter_fail
accounting and frame discard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-sun=
8i-rxall-v1-v6-0-784f50f01fcb@gmail.com?part=3D2
