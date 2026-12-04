Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356452;
	b=TylZ5gBehQHc9mv3DAfKFUSNiQg/+yw9NLniKmhUPu2rdg6u2l3EE8HRY/ugRC6zsm1X
	 c7E5wZ1ww9JmUUSGAXhuxSITnMSoo8VNFafhOYQ335I6yx627wWYfEXtZbWfEmD2K+wDS
	 p9GIakCw4vimIhoKxnaBYlf+51cY6aUqr4y9othuyUIk66qlfbDgj2yKuomK3GUANq9zF
	 ek8zMarCayoQ+XlS/NgtZB7RCgL7c9BTHjX4qbCBx0n+r6ThL7KYkobY/NLBEdCWyF4mQ
	 EqEulaBQl5BkVqbHo4nsNdIZbeEmOmUA4fyou/djN30Z05dRKtJmehfjNZAFtgEphhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356452;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=4SgN7Klf9haW3j1qKwnkpnlCIedH735PCBHxdhFOP1A=;
	b=xSRrQP4tpnu5y3A6fqRNOqJE/LJ7E/49Ad0HPqO9Fmwxe1DLyB8sNmHieBqp73sAvpEu
	 C9YZal9908wmSKpkdDjFXp1WTKm3ayMuZy5t7LpMSwCsK1HxpQRv/EqsMZ/WNkz/y01yX
	 4j8Leq+n25gh5U4a6vmaPQyPBr7Uf0jgdPez8qTfhztZrbiNIcWf7IbAAyBUdd61C0Hst
	 eBw/5Xy7WZz+9A8wX/hpMeN/m9DUIyXVEQ80P4dOeNYs8rhutrVvGrVaawfqokMhSCUWk
	 KnrLt/0fzTZeu4UnrC6mNwKXMXNtZ2ioirOpfjRBm9epU72p6VXKNeMKCJZ6Its8+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PEJKMMbg;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349A4606A32F
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 03:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PEJKMMbg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4S
	gN7Klf9haW3j1qKwnkpnlCIedH735PCBHxdhFOP1A=; b=PEJKMMbgzH6F65y2ID
	b4Ir+YhOZrCLRqXrpycE5gPaTuQwHnF/QINO2L6wnz+WK6UGSEy5i0MEvIwOdXam
	grw5E+tQUtMuYfPwDYMUMVtwVPskeItNFTb8yvE6QUTaQqdoXu1fEOmNa5Qjrpuf
	eE+orh/n4OZxATPnzUD90pqwE=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBHxi9FORJrGPCiJw--.8808S2;
	Fri, 04 Dec 2026 11:53:42 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Maxime Ripard <mripard@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] pinctrl: sunxi: Serialise per-bank regulator request and free
Date: Fri,  4 Dec 2026 11:53:27 +0800
Message-ID: <20261204035327.482831-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
References: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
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
X-CM-TRANSID:PigvCgBHxi9FORJrGPCiJw--.8808S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1UGw13tw4rXrykAr18Zrb_yoW8GrW8pF
	4YgrWjyr4ktr9agan7Cw1SqryFgw43Aan8CrykCryfGFnIgFsavw1Y9r1YqFyfGFWkGryF
	vrWqq3Z5ZF1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uov3nUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7ge+8msSOUf4wwAA3Z

Hi Lee,

On Wed, Dec 02, 2026 at 09:30:04AM +0000, Lee Jones wrote:
> The pinmux core invokes pmxops->request() and pmxops->free() without
> holding a controller-wide lock.  When two pins in the same 32-pin bank
> are requested or freed concurrently, sunxi_pmx_request() and
> sunxi_pmx_free() race on s_reg->regulator and s_reg->refcount, which can
> result in duplicate regulator_get()/regulator_enable() calls or
> addition-on-zero refcount warnings.
>
> Serialise per-bank regulator acquisition and release in
> sunxi_pmx_request() and sunxi_pmx_free() with a mutex.

The race is real and serialising the two callbacks looks right to me.

One note on merge order: there is an in-flight patch making the per-bank
supply optional:

  https://lore.kernel.org/linux-gpio/20261117231807.264348-1-hsyysy@163.com/

With that patch sunxi_pmx_request() can return without taking a reference
when vcc-pX-supply is absent, so sunxi_pmx_free() must not call
refcount_dec_and_test() for such a bank, or the refcount underflows.  That
check has to sit inside reg_lock, after the guard, so it cannot race with
a concurrent acquisition:

	guard(mutex)(&pctl->reg_lock);
	if (!s_reg->regulator)
		return 0;

If this series lands first, I'll rebase the optional-supply patch on top
of pinctrl/for-next and keep that ordering.

Thanks,
Yang

