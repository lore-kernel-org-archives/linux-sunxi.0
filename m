Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675893;
	b=RuUhCWO9dXMyi8D9NBo3JL4qPBeAxTM8eQlQczUR/pC+R9iU80Y2O9fc/s1uU9wGmbAe
	 SoGkNCtQJ/2TizJpyXD+OBy+/goJOuLjdN8X6BwysDYojLQzjuOBXo9ZX7RQPCplpFxaL
	 wNwQ9F0gSyvqDC78uDMELy53IN6ASjMCBg7pcE6t6Ngf2842f9Jx7g7NRP+2Nq1eWF+Wl
	 BXOiAlsfbBUQUfVu/ReSo7rpFl5PTNrIB7NjZhvUFW3DZ5vBBeNjIHCiqiHNE0tEyPGLg
	 eBiDsr7VF+5EYZH6/QFOS0buHTr1GGz81qZL/d/OFlNEoLW2iRRLk9B6qo7myDfas8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675893;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j7qeTw34CYXx3HWNvBWb2VnHQN9HGSAckM4iNabo5B0=;
	b=yhsGvx45LwSZqWNwnpXnM3AqXRdoLEvM0NQAYFimMmFdMg4hKpCDe3hAkJt65Qz15ToM
	 +MCO3Kqb4A8du9O44PK0LLuERBwe6wOZQZ78R30YZUfNCXbvSWhrNl+/wYJXBlbPwLmc7
	 coVspyt7SobNuvEer0P+CAN5Dgsq8wmBpU2OVmq95rsZj02klVUkY3AzlIgBBXiv/opES
	 kgDCtIlegPGGUzR2hVwhoip1SPtwh/Ios3Mr/5QdshaPLgAhJ/on6l7TOo0Rc4m0xQxVN
	 5phUeUMqj0M6kPuDGkn7fbT8mYs8ijirYMmRXiVj3Pb0yvXruTbIN2+/OvgFzMPu+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HifqFCqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F666606A335;
	Mon,  7 Dec 2026 20:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HifqFCqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921011F00A14;
	Mon,  7 Dec 2026 20:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675892;
	bh=j7qeTw34CYXx3HWNvBWb2VnHQN9HGSAckM4iNabo5B0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HifqFCqj1g9J2/2TydK9KynRKekygS346Ba0PXGs0lHZ77BnzyzS1ZbRviY2AAv0B
	 XPrHMQiG+FPOt+996rnP8uvsxtVGlzVkY0OkBWrj+F32nMxwjw59cw33srmEZXbuJV
	 0PvO12dsZryc40c5fCp2FjE/krFcefE+19GbBTvYPRJBNZOL0VpgjqxtELXY9LiZ/1
	 0rHIo+xX7pKfP8PSEmQeDCAOtqYgSLo5Z/n3rfOvRYsncB45KxwxFvibuIchxYYuAw
	 nW+/5U55PtdNXQkcKDf7/txVfUanzzqkW0PwVpeXtNRqh6FMVyVuJfZqUI4cC9yLlK
	 vJYLBZwMRVOsQ==
Date: Mon, 7 Dec 2026 14:38:10 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy:
 Add Allwinner A733
Message-ID: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
 <20261130011623.3475209-2-alastair@d-silva.org>
 <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
 <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>

On Tue, Dec 01, 2026 at 10:07:49AM +1100, Alastair D'Silva wrote:
> 
> On Mon, 2026-11-30 at 08:24 -0300, Vinicius Pedrosa wrote:
> > Hi Alastair,
> > 
> > On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> > > The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> > > to the two PHY reference clocks.
> > 
> > My A733 PHY binding v2 [1] already adds this compatible with the D1
> > fallback, and Krzysztof acked it. Your patch adds the same compatible
> > without the fallback and requires a third clock.
> > 
> > On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
> > specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
> > left enabled by firmware, so this doesn't establish that the clock
> > is unnecessary.
> > 
> > Is there a manual reference or a test showing that the PHY needs
> > this clock explicitly? Could we keep the D1 fallback when combining
> > the binding changes, if it's still appropriate?
> > 
> > [1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com
> > 
> > Thanks,
> > Vinicius
> 
> Hi Vinicius,
> 
> Thanks for pointing out your v2 series. I tested `CLK_BUS_OTG` gating on
> an OrangePi 4 Pro via `/dev/mem` (`0x02003304 BIT(8)`):
> 
> - With `CLK_BUS_OTG = 0`: `phy_ctrl` (`0x04100400`) and `phy_ctl`
>   (`0x04100410`) read `0x0` and writes are dropped. `pmu1` (`0x04200800`)
>   is unaffected.
> - With `CLK_BUS_OTG = 1` (even with `RST_BUS_OTG = 0`): `phy_ctrl` reads
>   `0x40000000`, `phy_ctl` reads `0x00034818`, and writes succeed.
> 
> I also booted your v2 series on the OrangePi 4 Pro without
> `clk_ignore_unused`: `bus-otg` stayed gated off (`enable_cnt = 0`) and
> the onboard USB 2.0 hub on USB1 enumerated at 480 Mbps.
> 
> I will rebase v3 on your v2 binding and keep the `sun20i-d1-usb-phy`
> fallback. Since none of the four A733 boards enable USB0, we can leave
> `CLK_BUS_OTG` for when PHY0/USB0 is used.

No, Vinicius' series should be fixed. We don't want incomplete bindings 
nor patches that don't apply because of dependencies.

Or maybe this is another case of needing a bus/interconnect driver to 
manage bus clocks?

Rob
