Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045467;
	b=WMTVAX85NPgerDMaTmqZgLXsV9Ch6S8w7m4sd4Qz0OLhFVI8Lk13y0v3eq+LfieowOvx
	 ljI25kg4bnfP7egty3xBWusvSND9RCESDsShIJIVltptKfXt63J/s0XRcWthMR7q7/5XO
	 LL7o5nmJBzjq071jej1yUlLcxuvms6i6xpQMbKzKsnuBP0E8q7IjP/Q7XcNVAuhvmha6f
	 wAEAEpZsBI60+7S8s/i5BePukRfOzODhYCO+YN0yLk8psqaRez8Eiyfn0eZjNSYN2pRcg
	 uaPVr3Bwv2fv1ewa3b8QwHkGkoP9GwVthvBA7VyIMEEVaXyyL8/VZdg8JxqW4gQZbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=91Yt8vKprflJsAHI5yKk1Lnm5+x2P2e+omzRPm2hfAY=;
	b=soCEi6swwN3jxP4YACBBE/k3Womp1dvAdTszbcqjEeKeeapZgADK752C+vdH+dstilGK
	 gZQwLTtWPvfO7Oh6PbY+kin3406HVy93WTmfSTUDKuU5eQspUQgOyHv4KYI6Ngh5cWa0L
	 PgIYIAMNVTiLzC/kXkMWS36NAtIsa6JUbBKMftmyJjlOn8DBjbJ+SiqjMX84AFZ6o+6nd
	 e2oOtRSUwu9vPdqqG4u9ypFLoxdp/u8rj0m4BxBLZIwDpPBzKEdPTa/Y8EO6TcEcvBwJO
	 ZwTKjoogn7OlLR50h36PdVCpkcRxwScs32jxXWDhRSo9SUUozvwnw2ymUesHLncFJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oByaLB+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471EA606A31A;
	Wed, 23 Dec 2026 17:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oByaLB+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47A91F000DA;
	Wed, 23 Dec 2026 17:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045466;
	bh=91Yt8vKprflJsAHI5yKk1Lnm5+x2P2e+omzRPm2hfAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oByaLB+WeHt4euhDs0ZbZnmHNFef2AqdSJhPGS1czIzHxSJbqv9rBulFnZ1Ho9SXG
	 hvTBj+aBIAxQvuFDlY1GQvvpIWuRy2OqNkG/YZOyCjYvuYHnEo/6Mey/bImAEC2q+M
	 SmQ5SUTn3tLdpFqbJpHeqOFSXLZ0rFJC2vocmrzO+KicjZfXBAhz3mEvtYtJhwyX2t
	 St9k+aFY10icGOsMJOWO8s21NQm/164HOrvjZk9qU5Y4NHcLHJPmWOeHcm7KjLDc09
	 f6JUM7nFSnkeJJJDsPpVilc8qB1LzTRspVCSEwgF7tBRp2KbX7Yi3QbpiUdB4ajMza
	 JOM1ogt7RuqSw==
Date: Wed, 23 Dec 2026 22:34:18 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
Message-ID: <ayv-85146MRaysYs@debian>
References: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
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
In-Reply-To: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>

On Tue, Dec 08, 2026 at 10:53:32AM -0300, Vinicius Pedrosa wrote:
> sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
> forces the session end, sets the PMU passby bits and re-routes PHY0,
> and doesn't check phy0_init again. phy_exit() takes the same mutex and
> can finish in that window: the work then writes PMU and OTG routing
> registers of a PHY that was already shut down, and sets the passby bits
> sun4i_usb_phy_exit() has just cleared.
> 
> Do those accesses under the mutex and only while phy0_init is still
> set. The extcon notifications stay outside the lock as before. A
> work that was already running when PHY0 is exited and initialised
> again may still apply one sample taken before the exit, as it did
> before. The run that init queues samples again and corrects it.
> 
> This race was found by code inspection while reviewing the PHY0
> clock lifetime. It has not been reproduced on hardware. The change
> was checked with an interleaving model and a W=1 build.
> 
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

As Sashiko mentioned, this needs a Fixes tag.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
