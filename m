Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063453;
	b=LNu7bh0YQYTiL2ez5I39QkJTbgr4yRPsS3lncqrufecdc3II/7LJqyfM5+dSIyCru/JL
	 2x4orhnzRaJsFs/DFSOJ4O+Idnect0Xa52sGYUizfYSpbTSWUQ//kpSDaXrcMub80J8lj
	 5Gf7g2fii8I93sKk14sF/BKKYSsYJJ7pxwCMycPc/iJaQjs5jFP38TGjxUEvl/NjbBby3
	 oWOh/YyZmimX9DIbet3yVcno78AslviPSm+1JvraY0VjNJHz/NQG9aoSLZqzgtxWbsCSu
	 hwc9jGp5CqvWNkygzXALf2xZw8q8zas7X89l1PbfRXoDg8PGSwDqjlekxWM1Jsc9rlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063453;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nF6jQ6UO4hKJ5Z4kDMHrHBSnZfGG9LleWQBVTLh072o=;
	b=yOBuq85e51R+3ScMcbmdCHViamUB63wcc+d/RnBBh4+i7OQ0PoQ+Rs9mo3WL03s9ehn4
	 aoR+PuYpEUSjGa4pVOee1FC7bUXRQMtxu8MURSkvx5aGSfhbuCrYHNjvYMkZ69wZSvTdb
	 5c5J4+mrd+p5l7twdiq0LJ8SMCZhjmi8Rp1tKBJIHwW9jmcQFq3jCcLSJZpy4+YbB4QL4
	 rkfiKFUWhFDPEDSuA2Do9LKbcr/hIV5O9kIK5C69OMxS+fhJqgvFfLBhNYAXyC25N4UrD
	 dRSEhCoDUgkHMdE5JEhUkGwviU54sboWgVIZgnFZ35AHdjejJGxwYDKEHL2EfR3oDZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="g/K9mWy4";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57D260A3811
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 18:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57D260A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=g/K9mWy4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063451;
	bh=3Sf8q8WjJmO/7t6kUU4tGkQNP4+gqwl0AdUxLehtFbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g/K9mWy482KTS2TEDv0hUJ7BxYJo6KbEtEjh6aKVGnnwbIdxYpp2ejvgSGWsFoBAG
	 fh0CFEdTJo6YlSMc8//tvNh3p1aazQtFpFOHBWbXy/pGag/eG6gq5r2ZR2YbJTGsQz
	 +yaylYvaymnIPDJ1MBJRt8oxIcL1bz4J/XNsOiKr3PimrBJNoIalFddRMOsrOLsFdl
	 PvlQJ8/XEgbqQoKFOxnSIGYM+TvJqMpKokxkrQOypGZraOfkaswrp7vplEcL9xwITd
	 3AdRRP5NYMY3iYUzRw4dNJii+0eD64sjssSQP0PYnukTmNNh5XdtTX+A8ut/rHEYL6
	 vSBsmBkkBDMXQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8F26317E0048;
	Mon, 30 Nov 2026 19:30:49 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: sun8i-di: Don't sleep while waiting for coefficient access
Date: Mon, 30 Nov 2026 13:29:39 -0500
Message-ID: <179606297702.348956.2582925171852177076.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104185930.885203-1-jernej.skrabec@gmail.com>
References: <20261104185930.885203-1-jernej.skrabec@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 04 Nov 2026 19:59:30 +0100, Jernej Skrabec wrote:
> deinterlace_irq() calls deinterlace_device_run() to start processing
> the second field, so it runs in hard interrupt context. However,
> deinterlace_device_run() waits for coefficient access with
> readl_poll_timeout(), which may sleep.
> 
> Use readl_poll_timeout_atomic() instead.
> 
> [...]

Applied, thanks!

[1/1] media: sun8i-di: Don't sleep while waiting for coefficient access
      commit: f478c1d4f2d00e539a15ddc6e435d5e49411f014

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
