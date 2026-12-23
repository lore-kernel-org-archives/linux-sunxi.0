Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028601;
	b=1x9HzHJItKW6ST7LxNhZM0/SQk0G3/TJlf9RKw93tz5VDHLAEHii/iX6FiuvfIxRIouD
	 p7qDJ1c/erIwspf6QRrbtShTw61ceug/drLt9jcg3SbaVBLeGl+dI1a3XzlbMMPojiz9S
	 rnlV6K4208vc9Yk09LvnhDktMKDWKuA7UVo9/O85k0m4AUevVH9OZXudVdvCwjtJQ6pb3
	 pobCPRJitL44ZPAm9TKBVLxalwyRku0b2dKoTPomC+PSDtwx8W99Ooz0PISXiXdGsWaDC
	 pQ0O3gm33+f9D4ky/VjeCIkjv8IT6dqcydcoGgSN5+yWbQ1BJk0jooAVT364Ybe5k4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MD7nDw8LEEHhSomFmXDTVaqWAcyhAPvA/jshOP3jVBs=;
	b=AkEIszCN3qePe8/pnr9lVvHDMhccA6Cf8TJLNnZ1sf74Za08L5X5WG1AjuhC55IkHlNC
	 glBW/fpdtqNzAdRPnziBnRtx0xfqjpU0421Te1nyw58Tbsv7yZ7bHbho82P2GW+/l684a
	 rf5qDoZA3ZiBiXw6igWs9bmxMV1cSlIjII/amDApmK7kJydU0a5IBthkzqxvTgzElNEhX
	 SsAsc78DwhsTVGRE3O7bM54FxeIPpwh6MWSxxqLr9omXPSkb64z22DlJlrIikUA1wSuH2
	 0Gbo02weD8EIZKMvvPTRnaWwdjj32vrHpSNVfb3KBdjr5Bwb2aZ8ymgyq3uY3sUX0ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxnFu15y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB86606A336;
	Wed, 23 Dec 2026 12:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxnFu15y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBBC1F000DD;
	Wed, 23 Dec 2026 12:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028601;
	bh=MD7nDw8LEEHhSomFmXDTVaqWAcyhAPvA/jshOP3jVBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UxnFu15ysHuscu54KHJatDoBER4266WJUjc4x42KxKlH4rXw0f//P8RTOlvgcciq8
	 mtwC4gBbOoc5aThu8gwHwY97MuVkIJSzxVgEcUDC/obySLSrChJ4RUpjaCaU+B6V0r
	 CnAWk3rG7IdChAgXM4GURz1hXL2DWKhCxZCOCJ67a5l55ABtHltYgXmN71+ZhA7ITD
	 LhwsPVmvUBvG8c0FEBM+6hOx6XYxsImqzOcyGYE411eWnNy/3qqDyqOBvZb4jFCskN
	 7PdCNShsEVrULjIZKAwsMSSG7aDnE1uYthx6mu6P3BecbOk7EyheEqc3wbzEkZpbZP
	 4fOyf6lRGdB3w==
Date: Wed, 23 Dec 2026 17:53:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Cc: Bin Liu <b-liu@ti.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, Hans de Goede <hansg@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Maxime Ripard <mripard@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 3/3] phy: sun4i-usb: Fix phy2->clk2 reference
 imbalance in sun4i_usb_phy_init()
Message-ID: <ayu9INgFPN9NP7iW@debian>
References: <20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com>
 <20261125-usb-sunxi-reset-fix-v3-3-855c43694f78@roadbobek.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125-usb-sunxi-reset-fix-v3-3-855c43694f78@roadbobek.com>

On Wed, Nov 25, 2026 at 02:11:18PM +0000, Bobek Brzeczyszczykiewicz wrote:
> In sun4i_usb_phy_init(), the needs_phy2_siddq path enables phy2->clk2
> to access the REG_HCI_PHY_CTL PMU register for PHY2, but then disables
> phy->clk2 instead of phy2->clk2.
> 
> This leaks a prepare/enable reference on phy2->clk2 while prematurely
> disabling phy->clk2, causing a clock disable/unprepare underflow when
> sun4i_usb_phy_exit() later runs.
> 
> Disable and unprepare phy2->clk2 instead of phy->clk2.
> 
> Fixes: b45c6d80325b ("phy: sun4i-usb: Introduce port2 SIDDQ quirk")
> Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
