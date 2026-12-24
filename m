Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083723;
	b=Vg49B3q5ozibuG/tE1skF/TukBUU7xg//4bf1TOe20Itd9HqW/aM5gOZcg0hJ0kqy2W2
	 9KOsmfh/rbVDB8js8YQP4dcvxSfXDs639N6gVcGwGOjD3yJrus+wAwuXvAqGU7I98yphm
	 Klz9KB0AtHMAhWemwiK43al1ly1xVOAGYmpLAL9pMCx4hJtVEUTkyB1iRIE86Y+/hT8Gs
	 YF5fqky3Cap8nhqbmNjMfiK6SkA4NqoTbKTjmr2CZ8iYe3LF1aaHNVhcJ3UHttH0Jjzsn
	 6ZElVIPMaBJ4gBxbRd7ZMn2zJvo50ka656nGkfeVYlrwOjVauhH9jOI+bxMf95vIOdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083723;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q4rur2UbmICGdbne+WWbwRFCXvh2w5D++esaU4XrxWM=;
	b=E2iaFxTA2DbaTSMsAWIzpZeCJalhSrgeo4jcoYJmkjxMlb7dZ9hNGm6CUBsJpZsRoTJ7
	 nIAwOD+637Jr9fumGg8sZ06sXoZNq9LmjoySKQuCHivlqmFZd6HHUPFXVxg4DaJWi71Wc
	 +S2OC63BoOOnrOmUFdkknYt4XgsvAUZr/mTWL+mTFQUYaO4dr3wYX3BBViVSouoj3Tl82
	 N06wKYVNb7g9IDH2iyc86a3UFC6ukTfDMcqEe11uenktlpHBQdMIJ1sKAuDEdGnFmZKws
	 QBmeX78JfR5y3zZL+kp7hociWif/KbsEvXbfy0ZxxarU6aV6l6QWeji+T+2qkp5LItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F47Vt+q7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3472E606A31A;
	Thu, 24 Dec 2026 03:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F47Vt+q7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21031F000D9;
	Thu, 24 Dec 2026 03:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083723;
	bh=Q4rur2UbmICGdbne+WWbwRFCXvh2w5D++esaU4XrxWM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F47Vt+q7SaoXWxnJ83pQWwOq016SxLAnxdNDe5S5WrxdMCLyAU6NWLogWJ5uO6D+F
	 N+0m86e9JtCiNx59gjL1sBfO+JSSRr8vfYhZCwOrpSi9r7OuaVpo3a+uusNb+n9VNY
	 d5TpmYYmum7syw22FsfoxP9z5CmfbsR4MxYBlos1YxZtfW/OOM3AJJgVatiy6fLMbv
	 StnxNuZap7qx+psIFN5w+SJRArOriC8p0YMOXBGYIRFjhNmk3ZKPq841mwtYrUvzqW
	 E5J5rXxU/DsbzjxyByiDHsGan4glR1VbX/JEikIfY6p4utHb7T90pim9jc/qtqVE6J
	 ZPG3Mr14uVTiA==
Subject: Re: [PATCH net-next v7 1/7] net: stmmac: check RX ring space before
 accounting descriptor errors
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:01 +0000
Message-ID: <179808372146.179043.4417973051129799128@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message understates what was broken.

--

net: stmmac: check RX ring space before accounting descriptor errors

This patch moves the next_entry == rx_q->dirty_rx check in stmmac_rx() and
stmmac_rx_zc() so it runs before the RX descriptor is decoded. Before the
patch, a completed descriptor could be decoded on one poll, and its
counters bumped, without cur_rx advancing. The next poll then decoded the
same descriptor again.

> net: stmmac: check RX ring space before accounting descriptor errors
>
> When the RX ring is short of refilled buffers, polling can count the
> same CRC or length error more than once. Both the page-pool and AF_XDP
> paths decode the descriptor, updating the counters, before checking
> whether advancing the consumer would catch the refill index. If the
> check stops the poll, the next poll decodes the same descriptor again.

[Severity: Low]
Is the description in the subject and body narrower than the problem being
fixed?

The repeated decode is this call in stmmac_rx() and stmmac_rx_zc():

    status = stmmac_rx_status(priv, &priv->xstats, p);

The rx_status callbacks don't only count CRC and length errors. They also
update xstats for good frames. For example,
dwmac4_wrback_get_rx_status() in dwmac4_descs.c does this:

    if (rdes1 & RDES1_IPV4_HEADER)
        x->ipv4_pkt_rcvd++;
    if (rdes1 & RDES1_IPV6_HEADER)
        x->ipv6_pkt_rcvd++;
    ...
    if (rdes2 & RDES2_L3_FILTER_MATCH)
        x->l3_filter_match++;

It also updates the PTP message type counters, ip_csum_bypassed, and
error counters other than CRC and length, such as rx_gmac_overflow,
rx_watchdog, ip_hdr_err and the SA/DA filter failure counters.
enh_desc_get_rx_status() and ndesc_get_rx_status() follow a similar
pattern.

On XGMAC, dwxgmac2_get_rx_status() returns before counting anything for
error frames:

    if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
        return discard_frame;

    if (rdes2 & XGMAC_RDES2_L3FM)
        x->l3_filter_match++;
    if (rdes2 & XGMAC_RDES2_L4FM)
        x->l4_filter_match++;

So on that hardware, only good-frame counters were double counted. CRC
and length errors were never affected there.

The code change fixes all of these counters, because the dirty_rx check
now runs before stmmac_rx_status(). Could the subject and commit message
say that every xstats counter updated while decoding the descriptor could
be counted twice, including counters for good frames, and not only CRC or
length errors?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com
