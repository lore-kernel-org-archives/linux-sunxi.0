Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666695;
	b=qYhnzjqyydKe3eb7rNB6LWc0P8L1JGYQ70kytTa6a092oJkZt3xYpBjUikgQHu5TZhHH
	 22oY7jhNWaz2BPA/7XsPRM96jkIZxuHHr0YgOAT62he0zmkBbxWC11ACgmosyV8298Sjk
	 BIxc8/dbbcTO+yIXYUxQ/y6Btv+ULQ/hq5R/f6nHFw5Ur8C/arhY3HhQECTSaA+32QiAT
	 kaMQNuiYJgcJd4PuN7NPiIEHfZK7YjM51POC9dQoyn0UHgVHvpnVHK1zgvk6vIWJg+kSh
	 VEeSts5CoknHsgBmpiZw9KyMEpBFt9eWjLJrdp06nw0MgmyZb68dqCk/8KuB5X0GTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666695;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fjwk+hFS+5fqK2EMF3PjXsWsVcxXpf+ShI4YXYBck2o=;
	b=qG/7zhZaruFv/ojGAEps/Sh68Osej/oBOcZyDjzqUG+9KokhadpLGj5Ng0Bcabp3liQi
	 TSe4CVLXWl9wlBNqYqVAhYB6J33+v5FS6Hud4/fTL82qpXzbzS6gPEMbxhbIFAKQtCH9I
	 pN6zGvoIS5enr41BmTS2vSqjAZkgVwB5adSiajk1OYGh2iXytilgNo2otkpv2NOhOexVZ
	 KWCvwb57VD3xF1pcQvaZu0y5Awzp7oYkbeR98MoxjoGrSmQ74MtkXih5XPUaCbBF0IFj0
	 GHeZhpqsMv+1ztB15ulpjsU22tN1Eml7zPhblgcAdp7YwQT/fssBuoCR73CMZUcVwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B48tIaam;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5080606A687;
	Mon,  7 Dec 2026 18:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B48tIaam
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60ED81F00A14;
	Mon,  7 Dec 2026 18:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666695;
	bh=fjwk+hFS+5fqK2EMF3PjXsWsVcxXpf+ShI4YXYBck2o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=B48tIaam+acuFp3Rdt+XdKF/rd4de7DqaPOnF0FZfTyNDVGY1LrQ70lf8Ze2GNRjk
	 D6iQUADsJC1UYQFAkBbIsfyo5vG4pUk4WWYkMzmg0CbZ4A+tG2qFg1S9l3LOrkbdNm
	 TIy/GoiExbxwERY9u3jdNOV+FLUGbd88zfvMZuGVVqpYbPSPC7GX4tnCCu+XAqDRvd
	 pBD3DkWndQOM3pGOJJhlhB7MSGXqN1KbTj54Zg8D/DE4Kf0/jZ31YULfZWt8AGuAtR
	 DHkNa632MIKO5GgcE5mQmYvTatcwU4IsO6zShqddqL4yENzy3Hn9XQ+2R/nUMWXYIm
	 +DIFAO3PD7ayA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: jernej.skrabec@gmail.com, samuel@sholland.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261112023126.118228-1-zhujun2@cmss.chinamobile.com>
References: <20261112023126.118228-1-zhujun2@cmss.chinamobile.com>
Subject: Re: [PATCH] soc: sunxi: sram: Release node references when claims
 fail
Message-Id: <179666669414.1981733.12681055419071794887.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 02:04:54 +0800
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

On Thu, 12 Nov 2026 10:31:26 +0800, Zhu Jun wrote:
> When claiming an SRAM region fails, sunxi_sram_claim() leaves the phandle
> iteration before it can release the current node. The rollback loop also
> parses each previously claimed region without releasing the returned
> node reference.
> 
> Put the iterator's current node before rollback and release each node
> after undoing its claim.
> 
> [...]

Applied to sunxi/drivers-for-7.5 in sunxi, thanks!

[1/1] soc: sunxi: sram: Release node references when claims fail
      https://git.kernel.org/sunxi/linux/c/0579c829dab1

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

