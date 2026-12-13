Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154398;
	b=5TGnqhA9zlDLreia6BUxOkdcb8ERD8pDg04N2c4crT9yDU4aJqyH/BE/+YTGNNq10cl3
	 yYkTwiUXpqw8gWk8lCl25yHYAKcFgMECE397ZS/GnrrH5C7KRy3KhhbAxqTKo4imSH+3I
	 I6Ty302hfQVOwMVYoD9XeAIKB9BqR3VsBeSMGcspMSVucQNTssI+GtqqOvtzZ2DIRGBqj
	 eLKNJqjulzpz0OyRR7JR7C3ohqWjkHHeouwu9Ydl26SpeNKFNtCQZgMBXaqXwqdAZib3y
	 JEAmZTrtqhJEQyVyBxxvaP0Rp1LDFgs/G2NzlMz96fp0bIDe2pDIPziD5hZvoYKOpFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154398;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5IyArfNArE5x47k/2xeXO3/oPhT9UMqWp/0XvHiI7y0=;
	b=Lij/gmHaMgw9jLy1MRhuIOg10fKj4L5xMi5PPRq8EVWcDAaUoKS96wXDd8IcMcUDDV10
	 AcCGQrb3rKTtUePou56VcZUT/0I9XKUzbITq8Pj22I90zkiDdD9CHIrdKg/+E2JemKCUZ
	 QrgG0ifAdIeCxyF6i5tYEvxEM1pQVLfPxW7lcHCn8Qkredw6YdlncQyIee59uX18CfhMi
	 WS9P+WDkmNiD5KI3K4Y6CwCYybQQ/JymtjdU//rBxlIwQKJKSXMO9kBwfOJBdUI0UHWzZ
	 HreQdV2avKBuLfjr5BgweG0LaeQmocUAQjC8awAADLVhRNlm1WXWVwfFvXL006JzDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JRs/IZ6k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F11606A32E;
	Sun, 13 Dec 2026 09:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRs/IZ6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C285F1F01806;
	Sun, 13 Dec 2026 09:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154397;
	bh=5IyArfNArE5x47k/2xeXO3/oPhT9UMqWp/0XvHiI7y0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JRs/IZ6kVunDi88ekgQLYIcEa6M0lTucPhKrxIKUFTktMJWzPj3a/dDYDi9A4mW5i
	 pO8KLQmSTOwyge9jRcMOYvjTv21o+WVU/6gq4QjiNwVVFZh5qQTwiL5+4sB4hr4tKA
	 lvpVqanlISJCFR3S3hcnS/UaE70+p4fO7jxQA3kvE9R4sE88fWzV88Un576/2JfxRw
	 cxoQU9PrN+L0yyt29cEw/GM6x5hTwq359pLAAOa7qvFLL6a7an2/go9eQ0U/yT1Pa/
	 ZjShNPcsKdsM9ShPtXJXLb1PXKCdT2YQ62r6sWjI4q9xbEge8hd1mZvprLLkaNWm+t
	 ENI3V9N9V7MNw==
From: Chen-Yu Tsai <wens@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andre Przywara <andre.przywara@arm.com>, 
 Daniel Golle <daniel@makrotopia.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261130005242.3366676-1-alastair@d-silva.org>
References: <20261130005242.3366676-1-alastair@d-silva.org>
Subject: Re: [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600
 power domain controller
Message-Id: <179715439554.448095.2797118508382568931.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:33:15 +0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2

On Mon, 30 Nov 2026 11:52:42 +1100, Alastair D'Silva wrote:
> Add the PCK-600 power domain controller node to sun60i-a733.dtsi.
> The 0xb000 register window covers the 11 power domains (0x1000 each).
> 
> 

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller
      https://git.kernel.org/sunxi/linux/c/2f8e02bf2c90

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

