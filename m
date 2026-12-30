Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596826;
	b=owf5N6d8TSPrLtadYvl0IYc8jBU8el37kAqUuFQXTuTbwUnh9az0f04qjTHCV8LLZ5WI
	 lofCOYJ8D6tO32Sv+kTV4nrYXrxuTq9cehjiNN2yAdM9y7ztaZOFqipiYq9/WOWterk8z
	 fe/0V//hBcJl3UgJeYaoHpeayGkBAiErA00u69edhsNObamiu2zoEALhAKFKaIfVna4PV
	 iKcYzRR3rJIYuR4QjR3HZvVHyq91gneiLlQBMUVO2mccD91nej2mzDudeSbWJeclAUblL
	 LAAde8140GDSrA151j23+FxracUK9J9TdmWTrJ1xDZPwZ0a1sjnfYoujFPx67LIpN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596826;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=;
	b=fluV95MopTBGhCbwRkiDGIfJXl0H5NIv8c5mt2mGrh1aePfuH+RzI/T9tby/uREUoKkM
	 o0P5FclbYbs+Fyc31Duoi4z7mh2TF9pdZKhhCYPkcoTjgbRJ2jCFXYfv6MwPly2QfzGf5
	 MwS6h7n6+C49b1hQc8TmmOp0LT+T7otEGhZIe2Tkh5eJCjKV4erR0Q2bgmPFGOO48LrjD
	 vajXgQM+8WyHDpTNTl/XYdFJIFIZsfeptlhVmOxprD8snIYbqSIsXeO046wGJ+WKOM3YI
	 f7sE+GlVAQeEbuy1nx2/3DFFmbTIQ0GnM+gFb6uLJRWVowEIp+anbg8HCM2PsVtLZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=CxhP1pAF;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C85B606A68A
	for <linux-sunxi@lists.linux.dev>; Wed, 30 Dec 2026 02:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C85B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=CxhP1pAF
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BD629179D4D;
	Wed, 30 Dec 2026 03:13:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798596824; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=UVHDRUV0f8JdcMmOfUHAqjW0OuCwchZr9F8XJ9z4Clo=;
	b=CxhP1pAFxD8JwWpqDaKJByxd3ABqTrJdB3FPorSSkCz/xjcdYwyydyCc5HgUkxzwxjOv9f
	7EdbTZNlGMB1dbF0uS+MgYZk8+WNCA51wxh1GLZg3QsabSpqkV4cszl282bXPtF4afunFt
	yDXpZNVniRhQTehZmYH4vFyN2h3EbZrftdWNs52kbCAdZ50plAcRjsf9q6F3AH8yxzUyOE
	LC5bP5OBQnBxxIgpdIXATeVwnLZtwehj7o2Tj0DDuK3TjM4uIajVSsT5TXS7fLLC7fLMUD
	J3HLrjPpEFMAQ5t8rA0+8+vyynII+lXeOAR+mwOTB4dilL8PvfrXBpqiW136NQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: sashiko-bot@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel@sholland.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
Date: Wed, 30 Dec 2026 03:13:42 +0100
Message-ID: <20261230021342.2115302-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292226@kernel.org>
References: <20261230011043.2073398-1-leow149@lucidmail.xyz> <sashiko-outbox-292226@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:
> - [Medium] drm/sun4i: unverified RX_FLAG check in sun6i_dsi_dcs_read()
>   risks regression
> - [Low] drm/sun4i: dead multi-byte loops and CRC bound in
>   sun6i_dsi_dcs_read()
> - [Low] drm/sun4i: missing 0x3f Data Type mask in sun6i_dsi_dcs_read()

All three are valid. In v2, I'll drop the RX flag check, since I can't
test the A31 or the A64. I'll also copy only one byte and mask out the
virtual channel.

I'll wait for other comments before sending it.

Leonard
