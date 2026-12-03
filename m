Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306604;
	b=f1Hv65o3MVMIQhCHAU31meeqG4lCW5Hn/kWTGF7p96ucjabIZaJsGk9z9armPCEf5oZS
	 DjCYU4a3QkphvvJ6mAyFq+s1RU1j3DvfmCXjBOlJ9Uk0Mss2zYcVX7sLGywEnlPE5U7p5
	 wVKNflv6O+rnY9nFhDz6HO5/FVYP9guMKG5nVm6zZb01tJguWvoGW7+7dt6cs37h9t4Be
	 CH45fs1L1ks4j0v0mxiZSIAHiIAzWMX8pMmh4plaO1qSRrxIQjTJWH1SoI+a47BJzMKpE
	 NuVdkFYFTFWDDIb+5SMa+vxtjowWJrVt5BCkwWfdns7q1x27xAfU7fB5GNNbykBRipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306604;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=FvDeJ+6defYpa0/D3AISlNZd/5PRkTElYx0FjJ6EI64=;
	b=Kt0JCMBOL0JzJF8RtkjAucZfEqr4FCIjk8WQYkpZHVRgBh42f710NwHIHyHmzLDc7KD/
	 3yB8N/iHgnDzqyGS+WsqpEdexm4DMnDd6lW1WzD/ARp0/jVi0ZzEDdc9JDIAenPMPT9wC
	 xB3R/3T04SzNYg4CFh6r6Rti6QXMBQ06nFS2w+lYi+ySLSiLEyrk012h88rSXCSYJsZi0
	 u1Ad+RO4p27UnbkVNRosZG6Kikkjk+vYoOvUn273xp0dopG8Nv10/bTNjNtSN7RnRftnl
	 n+eOkWZIMI0QL0XsszVnGUfkZ70g1vFuPlFwHImyOib75xLitFZnAZPL2IAre/s7M7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNxLK0og;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3079606A32C;
	Thu,  3 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNxLK0og
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A70D1F00893;
	Thu,  3 Dec 2026 14:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306604;
	bh=FvDeJ+6defYpa0/D3AISlNZd/5PRkTElYx0FjJ6EI64=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lNxLK0ogG9zHEjQwCsYhqhlRSNreekJ/0YdpObjUILY1gKBvexZXI0uEdNWX+QzPV
	 EhvepYIJl5CjVgwIcgxgtYWOeDphiadX/F7eQy1eldsvDQLJlLXSsuT9tDh2DpeYz/
	 62IO+cUyhuuuHPaFhFg7kiNmlFr56P+w7u2w7MbAkj0F8aL5xXMTMChZFjj+CFUZ+P
	 Da4PI+myNLPjjKMtJetv1VRpDCwUrq2F0QX+jzOg2asE7EbC1nqx662+x0ZMgd9sqt
	 b+sTBlwIvj1Dwpns0O10DD0MCGW4HHoQGKOwQ+DPKxi53p0sIpz5TdrkZer8T6dBpz
	 Se977EW9rCnQQ==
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
Subject: Re: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733
 compatible
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Ban Tao <fengzheng923@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
Date: Thu, 03 Dec 2026 15:03:20 +0100
Message-Id: <179630660032.127483.14718749623296498644.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 22:04 +0700, Nguyen Minh Tien wrote:
> The A733 DMIC uses the register interface supported by the H6 driver.
> Add its compatible with the H6 fallback. The documented FIFO-status
> reset value differs from D1, but the H6 driver does not access that
> status register.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>

Please organize your work in patchsets targetting the same subsystem.

> ---
>  .../devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml      | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
