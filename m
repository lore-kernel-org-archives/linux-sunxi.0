Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593662;
	b=ZlVlOwlZnQLM+Luu64zhDAAnHSObpVJAPyYLnUHkFE6hzrw4tl/U4NZQf+0SZeLKYiD6
	 9DTQLizE7synztwdCBiZIw2Mo3EiaVZ8JTOlMJWg+yB7dOQm6kAuC28Dl3PuIF3dz2hqh
	 +o+5k98ZK1dULJT4yfKXgYWuamVJYNuIAsMGHi8dq9DV095W3uGVxL3eps4EdbvV3hKkA
	 P+LUW+zOBmXqAy2o/7+H4e1hog16cc0tBqtsN3qyvy+zUqxE0UjBIi/RQY22ShS2mdweA
	 D2ZMNaBKtLTIB0Ii9nIkq70YdIdPgftFuw7eHmMXJHGJwINDm4dNpCkbpeWi6+PywyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+KC0+jFBDu6NM2Elmy2hz2ZpVTStPpc8fzhp7q728/g=;
	b=LEaEWQx3/I70YijaqKli6s9LHQsBDezXRINqD2cP4eb5XbbDMUtwNKiScGTc31bBwiyJ
	 d7TKsyuwEuP8aaoRAocwwPNMS9h9jEdQTHIcMZlMdiF0E+hvcPrNjtrLQYZ4pwwM+Dcre
	 Vinxql9U+AfBEl+Q08t1YvMwtYe6G0m9Mrck0AzQsc6lPoBSn17n2Ko3WDM9LDkhPVHFc
	 UJ5r1pFBnYeFG7zgqxEslJxsmzL22QXyisT0jE/6NoKWm8BjAjpuQTsYGShYnuim7T4By
	 rGjn8Wtqf4iGqODi7fVMyLJuY/qG9nEX0rPYdzttKXyCVBVTg3oIrhHyjNmN4qJoE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzj5GID+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236E6606A335
	for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 01:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzj5GID+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C1F1F000DB;
	Wed, 30 Dec 2026 01:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593662;
	bh=+KC0+jFBDu6NM2Elmy2hz2ZpVTStPpc8fzhp7q728/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hzj5GID+5bN9TweMhmC3qIlFuD6mXJYuyloiA0h7Idtaly4qmbfQMrPnNrR+eefrW
	 s97rcObWbDCzoapiA7J1qkNm8XP1hYl8B2yN8zUU2Pj+xS9qBPkzb999h4u9ACXaPo
	 bK8YD7B+BD6ZAH+p02Un6+wIM1dvbuU5QM0tIogKo++Z/JYJjEeS3Y1QOS3cExIhth
	 BzkOScu2ont80ei6qXICUm+ATPsmrAIr805Retos0eOKVQA5NOs4qKypwsB5bDbCat
	 B/XxNb0yWpqhlNiz6lROiBTM+SukpRwfwWwNRBx5wMTfjti9s9eD8OSPEtDYi6uTT6
	 e6fMMpzz/3VSw==
Message-ID: <sashiko-outbox-292226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261230011043.2073398-1-leow149@lucidmail.xyz>
References: <20261230011043.2073398-1-leow149@lucidmail.xyz>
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
Date: Wed, 30 Dec 2026 01:21:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/sun4i: unverified RX_FLAG check in sun6i_dsi_dcs_read()
  risks regression
- [Low] drm/sun4i: dead multi-byte loops and CRC bound in
  sun6i_dsi_dcs_read()
- [Low] drm/sun4i: missing 0x3f Data Type mask in sun6i_dsi_dcs_read()
--

commit 6d49bbd64f982767d5a860f7a5a211d71780e793
Author: Leonard Widler <leow149@lucidmail.xyz>

drm/sun4i: dsi: Handle long responses to DCS reads

This commit updates sun6i_dsi_dcs_read() to inspect the MIPI DSI response
packet type so it can extract payloads from both short and long read
responses, and adds a check for SUN6I_DSI_CMD_CTL_RX_FLAG before reading
the RX registers.

> diff --git a/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c b/drivers/gpu/drm/sun=
4i/sun6i_mipi_dsi.c
> index 94c24fffd2042..77d1eb0cd8c89 100644
> --- a/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c
> +++ b/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c

[ ... ]

> @@ -944,23 +948,48 @@ static int sun6i_dsi_dcs_read(struct sun6i_dsi *dsi,
>  		return ret;
>  	}
> =20
> -	/*
> -	 * TODO: There's some bits (reg 0x200, bits 24/25) that
> -	 * apparently can be used to check whether the data have been
> -	 * received, but I couldn't get it to work reliably.
> -	 */
> -	regmap_read(dsi->regs, SUN6I_DSI_CMD_CTL_REG, &val);
> -	if (val & SUN6I_DSI_CMD_CTL_RX_OVERFLOW)
> +	regmap_read(dsi->regs, SUN6I_DSI_CMD_CTL_REG, &ctl);
> +	if (!(ctl & SUN6I_DSI_CMD_CTL_RX_FLAG) ||
> +	    (ctl & SUN6I_DSI_CMD_CTL_RX_OVERFLOW))
>  		return -EIO;

[Severity: Medium]
Can rejecting reads when SUN6I_DSI_CMD_CTL_RX_FLAG is clear cause a
regression on A31 or A64?

The removed TODO noted that bits 24/25 of SUN6I_DSI_CMD_CTL_REG did not
work reliably, matching the TX TODO still in sun6i_dsi_dcs_write_long().
Because this driver also supports A31 and A64 and was only tested on
A133, DCS reads on those SoCs will fail with -EIO if RX_FLAG is not set.

Also, sun6i_dsi_dcs_read() overwrites all of SUN6I_DSI_CMD_CTL_REG with
(4 - 1) right after sun6i_dsi_transfer() writes the flag bits, unlike
sun6i_dsi_dcs_write_short() which uses regmap_write_bits().  Consider
splitting the RX_FLAG check out or gating it per SoC variant.

> =20
>  	regmap_read(dsi->regs, SUN6I_DSI_CMD_RX_REG(0), &val);
>  	byte0 =3D val & 0xff;
> -	if (byte0 =3D=3D MIPI_DSI_RX_ACKNOWLEDGE_AND_ERROR_REPORT)
> +	switch (byte0) {

[Severity: Low]
Should byte0 be masked with 0x3f to extract the 6-bit Data Type?

In MIPI DSI headers, bits [7:6] carry the virtual channel and bits [5:0]
carry the Data Type, as packed in sun6i_dsi_build_sync_pkt().  Without
masking, any response with a non-zero virtual channel falls into default
and returns -EIO.

> +	case MIPI_DSI_RX_DCS_SHORT_READ_RESPONSE_1BYTE:
> +	case MIPI_DSI_RX_GENERIC_SHORT_READ_RESPONSE_1BYTE:
> +		len =3D min_t(size_t, msg->rx_len, 1);
> +		break;
> +	case MIPI_DSI_RX_DCS_SHORT_READ_RESPONSE_2BYTE:
> +	case MIPI_DSI_RX_GENERIC_SHORT_READ_RESPONSE_2BYTE:
> +		len =3D min_t(size_t, msg->rx_len, 2);
> +		break;
> +	case MIPI_DSI_RX_DCS_LONG_READ_RESPONSE:
> +	case MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE:
> +		/*
> +		 * Some panels answer even a one-byte read with a long
> +		 * packet: word count in bytes 1-2, payload from RX(1) on.
> +		 */
> +		len =3D (val >> 8) & 0xffff;
> +		if (!len || len > SUN6I_DSI_RX_LONG_MAX)
> +			return -EIO;
> +		len =3D min_t(size_t, msg->rx_len, len);
> +		for (i =3D 0; i < len; i +=3D 4) {
> +			regmap_read(dsi->regs, SUN6I_DSI_CMD_RX_REG(1 + i / 4),
> +				    &val);
> +			for (j =3D 0; j < 4 && i + j < len; j++)
> +				rx[i + j] =3D val >> (8 * j);
> +		}
> +		return len;
> +	default:
> +		/* includes MIPI_DSI_RX_ACKNOWLEDGE_AND_ERROR_REPORT */
>  		return -EIO;
> +	}
> =20
> -	((u8 *)msg->rx_buf)[0] =3D (val >> 8);
> -
> -	return 1;
> +	/* Short response: data in bytes 1-2 of the header. */
> +	for (j =3D 0; j < len; j++)
> +		rx[j] =3D val >> (8 * (j + 1));
> +	return len;

[Severity: Low]
Are the multi-byte copy loops reachable, and does SUN6I_DSI_RX_LONG_MAX
account for the 2-byte CRC footer?

sun6i_dsi_transfer() is the only caller of sun6i_dsi_dcs_read() and only
dispatches MIPI_DSI_DCS_READ when msg->rx_len =3D=3D 1, so the multi-word a=
nd
multi-byte copy iterations cannot run today.

Separately, SUN6I_DSI_RX_LONG_MAX is defined as 28 bytes for RX(1)..RX(7),
but sun6i_dsi_dcs_write_long() shows the command registers hold raw long
packets including the 2-byte CRC, which would leave at most 26 payload
bytes in RX(0)..RX(7).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230011043.2073=
398-1-leow149@lucidmail.xyz?part=3D1
