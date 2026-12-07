Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670176;
	b=cmaEJsG9zWdQtFQizAJmTiCfHk3ADlEIhBD7MJ0hDNd30nY5wZFjl4QDm1GFofb65Lfd
	 3Sppv1mctlGkJwjo5qQT9uVnTxyR99XD6FLn38WiAXtDxrJ/73bCnM0GEt2PKpwOjhROS
	 cH6GSUbI8jphizy/sENe/3F3NvrZVOXPGYd0CMHjAK6vNS3eB9nWAIB0aFdDKGaFBq1XF
	 Hsoz4lgD4md2yA7vfQVGblVDRHbDLcqGGtCjU0K1xgHa6o/ZdJ0VK9GchOXVSUuGDLO2j
	 rfbJYnXsxPuxr6p6ssJCSMaIMxMkx5R6Xzb8ZxXATnUIj+pR2bfiU4/UYyUyJ7vFvdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JN2TQxGjas2uqIhaKA2j2JHQDdW9RIVUdIedpVRfURA=;
	b=rgM400Ck9lmvqd5Fr6Qeb5d7puNx3iQ91D3ozo0zV5S6Fr0eyJBiDpsFpIzzeQiPl2i/
	 mbibzb3k5hy9p8OVbQkorDKou7jGS+ITs5vR7HKpq4XfJrzD7B5dXOSzHrepb1V+zl5ji
	 Z+q0THutVOG0sU/TR+QcSeJKYXamcxwsaf7MWfWJXbEoEKbPHWwAd8Tvuxkrr2KWMOWIK
	 pzmiQF1MraMmlImwtsew4QD7z6hunmeZ5M4fBppKbtG5G2uRFBn+LfBeWtI9G4coIJ9vU
	 g06p98Olnx88VOQjQFm9dkYXro9kdPT3PnADX7zuSldzDc41JP7S1jfFP82TCWYq+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4a4AG2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ADD606A32D;
	Mon,  7 Dec 2026 19:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4a4AG2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04BD1F0093B;
	Mon,  7 Dec 2026 19:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670176;
	bh=JN2TQxGjas2uqIhaKA2j2JHQDdW9RIVUdIedpVRfURA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l4a4AG2Dna+z59zQnxakHH/l4e5fZwTZ2cbvpbvByrD/0QUXaHTgcwVeXqvcDsucv
	 jnUbdLpu7ofvOFuKEBKpJNxXpZjDpbcuvrjbvmseqCQgJIrGNQxtavS0YChnKpQClH
	 xz0VoVHKc3qeji/6TF2Fv7dtFg1aN5jYJtiqZ6pWwUJw0p1e/17mgqWThEj6nOCC49
	 3zycWkIuVPvhmACnAWO6sjryWXiRbeFtr9AR8eYnS1+FdIhMLtkKXStwlaKHxL/phG
	 KxNi7cI9s64zp44VDtbSDwaITVexpjxYSjq2z9V0CSoC/TTY25mPy2gezr/JweLzPc
	 L/UJVpksNorAg==
Date: Mon, 7 Dec 2026 13:02:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>, conor+dt@kernel.org,
	devicetree@vger.kernel.org, maarten.lankhorst@linux.intel.com,
	Andre Przywara <andre.przywara@arm.com>, tzimmermann@suse.de,
	airlied@gmail.com, linux-arm-kernel@lists.infradead.org,
	krzk+dt@kernel.org, dri-devel@lists.freedesktop.org,
	linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>,
	mripard@kernel.org, simona@ffwll.ch, p.zabel@pengutronix.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: display: sun4i-tcon: Add R40 TCON LCD
Message-ID: <179667017367.2469972.7666713905773605438.robh@kernel.org>
References: <20261126214433.3562326-1-jernej.skrabec@gmail.com>
 <20261126214433.3562326-2-jernej.skrabec@gmail.com>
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
In-Reply-To: <20261126214433.3562326-2-jernej.skrabec@gmail.com>


On Thu, 26 Nov 2026 22:44:23 +0100, Jernej Skrabec wrote:
> R40 TCON LCD is similar to the A83T one: it has a TCON clock, which it
> also provides as pixel clock, and separate LCD and LVDS resets.
> 
> Add a compatible for it. H616 TCON LCD is compatible with it.
> 
> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> ---
>  .../devicetree/bindings/display/allwinner,sun4i-a10-tcon.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

