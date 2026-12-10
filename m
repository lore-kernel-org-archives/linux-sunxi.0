Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861656;
	b=G9wHSKwIf+RYY35MonseZhCfYldarKGi0oSElCSpRyK3QrRfrPOpg4Zq2qL4+a0LvoJ9
	 1znXoTzMvYnUiRwYhQS24dI8rqt7mHjwF6Kv84w2vZSAgcKBPLlz6n7tCgevNQskPWD1u
	 IQ6v8dnqD9sJ/L9Lh9F9M/gHLYpPsJzYmjzVFs/EJNtzY4Bg8iC49zkeVwtlBwF07Qv6f
	 KoIRF1dnMEOB1tZryh9X/6srnSdqXnqqbn77OFD0QDXyOIucPmPNomeYoa+jN+OZSlz6g
	 p/ZvUmiO7oTyewMhFhiaivgm6rFx/nnC6K/3tBO8/IfljhxIPrEhHXR0cYU74sCse/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861656;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2i2gjvvQQOGBH4idL3uCKGynqwhytmo+7kx2JH3ryR0=;
	b=c2b7Xsp+CtV952Ml4pwBMGjh4ht1/P5xnNwg22iwUqFuFA93iCeczkug9z7Mrwo4K76B
	 a/I/iK5AsfH92LMGgZtWkiLBykEELe52IvHi7BKl5Ql460ogP7v4XP6/RpMgI5ItdHgTt
	 vQtbOUg/dIfzT+rYanzqWmTg+DXPcdZTh+pY/vBcpFS4o/86Om/hUbaJN1aybSourGpsI
	 CcN3PrQ5VXfM3s5koxquLYZpMWqyhUDkHE35AgxrAppb8/de9AUkBhRspIQ13jZdqvr/g
	 K15eIA74LYADFoMHk7RsC+yD4MZrTQFQnODsOSt+F7epxtUBxctidv9JOFFSEt2yBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtoF3xsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE44606A31A;
	Thu, 10 Dec 2026 00:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtoF3xsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE45D1F0092B;
	Thu, 10 Dec 2026 00:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861656;
	bh=2i2gjvvQQOGBH4idL3uCKGynqwhytmo+7kx2JH3ryR0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HtoF3xsmwGI/C2snmQF5KrozUM2n1Nodca+GIbQN/eHKAx92jQniM/D+MhNiHCSOJ
	 jPqiI5DY0TUhVoBa9nNGdkFmKue3HoLb0h9LNH05yJ9Wf8aoKddjkquOEFPUhEY2WE
	 CAy0n1dUXG/CVY2k9ZscCHSRm8zLGVkDgOteHpKsonB1jPksyEKkJlDCxunBjRBRV5
	 opOt7iICCsZ2BdAxxerSLKVdZVuoPbYTy+uK2g8PgY0UEquw6xIQZKC0gDCOqtgChX
	 xW2TGRNTsTJz7zhC/7MZTanHUnog7gkp3UEwVXhHLPEONXWL4s5g17ITjo2Sc2VGKW
	 rPJc/rrnWXdIw==
Subject: Re: [PATCH net] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, vaksick@gmail.com,
 linux-sunxi@lists.linux.dev
Date: Thu, 10 Dec 2026 00:14:15 +0000
Message-ID: <179686165523.3148.5258650109280079462@kernel.org>
In-Reply-To: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
References: <20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch is titled and tagged (Fixes: 6cc2fbceb49b) as a fix
  for TX trim wraparound.
- [Low] acx00_ephy_tx_trim() replaces every negative factory trim with
  ACX00_EPHY_TX_TRIM_MAX (+7, maximum TX amplitude).

--

net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300

This patch moves the AC200/AC300 EPHY TX trim calculation into a shared
acx00_ephy_tx_trim() helper, which decodes the fuse as a four-bit two's
complement value. Any result outside 0..+7 falls back to +7 with a warning.
The patch also drops the +3 offset on AC300 and keeps it on AC200.

> diff --git a/drivers/net/phy/xpowers/ac300.c b/drivers/net/phy/xpowers/ac300.c
> index 37e40c16cece6..68534e6f4d194 100644
> --- a/drivers/net/phy/xpowers/ac300.c
> +++ b/drivers/net/phy/xpowers/ac300.c

[ ... ]

> @@ -370,11 +369,9 @@ ac300_ephy_ctl_create(struct phy_device *phydev,
>  	}
>  	priv->sys_control |= AC300_SYS_CONTROL_ENABLE_BITS;
>  
> -	/* The vendor driver supplies no transfer function beyond this offset. */
> -	bgs_effuse_code = (calibration + AC300_EPHY_BGS_EFFUSE_OFFSET) &
> -			   FIELD_MAX(AC300_EPHY_BGS_EFFUSE_MASK);
> -	priv->ephy_config =
> -		FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK, bgs_effuse_code);
> +	bgs_effuse_code = acx00_ephy_tx_trim(phydev, fuse, 0);

[Severity: Medium]
Could this lower TX amplitude on AC300 parts that never wrapped?

AC300 parts fused 0..4 used to be programmed 3..7, which matches the vendor
driver. With an offset of 0 they are now programmed 0..4, three trim steps
lower.

The commit message says 865 of the 1,694 AC300 readings were 5..7. That
leaves 829 readings in 0..4, roughly half the parts.

acx00_ephy_tx_trim() already clamps to +7. Wouldn't keeping the +3 offset
with that clamp be enough to fix the reported failure? Fuse 6 would program
+7 instead of wrapping to -7, and codes 0..4 would keep their current
settings.

The only AC300 evidence in the commit message is one board at factory code
6, compared against a different AC200 board. There is no measurement or
link test on an AC300 fused 0..4.

The commit message also doesn't say whether the measured AC300 board had
ACX00_EPHY_CONFIG_CALIBRATION_LOW set. That bit changes the TX level in
__acx00_ephy_config_init():

	if (priv->is_ac300 && priv->use_low_calibration_tuning) {
		afe_eq_rx_detect =
			ACX00_PAGE6_AFE_EQ_RX_DETECT_LOW_CAL_VALUE;
		tx_level_value = ACX00_PAGE6_TX_LEVEL_LOW_CAL_VALUE;
	}

So one board may not cover both calibration populations.

This is tagged as a Fixes: for the wraparound. Would it make sense to move
the AC300 offset removal into a separate calibration change?

> +	priv->ephy_config = FIELD_PREP(AC300_EPHY_BGS_EFFUSE_MASK,
> +				       bgs_effuse_code);
>  	/* EPHY_MODE and BIST_CLK_EN stay clear for normal operation. */

[ ... ]

> diff --git a/drivers/net/phy/xpowers/acx00.c b/drivers/net/phy/xpowers/acx00.c
> index cee6c7ff0278e..5fbf384710134 100644
> --- a/drivers/net/phy/xpowers/acx00.c
> +++ b/drivers/net/phy/xpowers/acx00.c

[ ... ]

> @@ -93,6 +95,24 @@ struct acx00_ephy_priv {
>  	bool xmii_rx_clock_inverted;
>  };
>  
> +s8 acx00_ephy_tx_trim(struct phy_device *phydev, unsigned int fuse, u8 offset)
> +{
> +	s8 factory = FIELD_GET_SIGNED(ACX00_EPHY_CONFIG_CALIBRATION_MASK, fuse);
> +
> +	/*
> +	 * The four-bit two's complement trim wraps from maximum TX amplitude
> +	 * at +7 to minimum at -8. The offset can also hide a negative fuse
> +	 * value, so check the factory trim as well as the sum.
> +	 */
> +	if (factory >= 0 && factory + offset <= ACX00_EPHY_TX_TRIM_MAX)
> +		return factory + offset;
> +
> +	phydev_warn(phydev, "TX trim fuse %#lx (%d), adjusted %d; using +%d\n",
> +		    fuse & ACX00_EPHY_CONFIG_CALIBRATION_MASK, factory,
> +		    factory + offset, ACX00_EPHY_TX_TRIM_MAX);
> +	return ACX00_EPHY_TX_TRIM_MAX;

[Severity: Low]
Is +7 the right fallback for a negative factory trim?

With a non-negative offset, a factory value in -8..-1 can't wrap. On AC300
(offset 0) the sum is the factory value itself. On AC200 (offset 3) it
lands in -5..+2. The only case that actually wraps is factory + offset > 7.

The commit message says an AC200 fuse of 0xd "encodes -3". Under the same
two's complement model, -3 on AC300 and 0 on AC200 are both in-range
settings.

Here they are replaced by +7, the maximum amplitude. That is 10 steps above
the fused value for AC300 at -3, and up to 15 steps for -8.

The comment says the offset "can also hide a negative fuse value". That
doesn't apply on AC300, where the offset is 0.

Would a saturating min(factory + offset, ACX00_EPHY_TX_TRIM_MAX) handle the
wraparound case without overriding negative fused trims?

> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-submit-acx00-ephy-tx-trim-v1-v1-1-ff8d0f6499cb%40gmail.com
