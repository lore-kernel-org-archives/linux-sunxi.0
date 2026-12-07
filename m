Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638107;
	b=23qHWkvHMkpfdPH9DTmEpZjPzTMU5oQchjw6IP2QkOBAV6CjaVR0fEzo215I4lzOCUYN
	 EcLBX5M6xZrqwAE9p2lHjKoODxUSHbcwb7WtOXwnVbnc+efWL8dZeQ91xRyG4KdT3VQkI
	 36XrQT3JcTbUo9lZHeHCByhn+MhPc7Zega7Q9ilegF5lZ91Bkxd9KJzsSLtG7MBNpZHTi
	 WcEmzoD2Zc/skR0KciYYw2DojE21W++9vdhHH0YEvyMcCAGgTB+jXzGmuCtiJCr2Rbm6P
	 wDKSNDZnxtNKQBH/fN5Lq/4ZKWzqCPykUybxcwDKrDWmTGpJl8bGQTl4LH1bQXLmzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=F0fO1/PXkl0aNQPa6Yzpmv9ThUw4b951xPu0GBoyiB1vps7U1sZrsncqKPu2h/WBLwRt
	 yzA/Pp6fS5Vl2n9d/fzmb7KXz/tBkzJVR69luc95oR7ExzBbRwfLFGMjbVZASSGy8qmp2
	 22Fc/J3mUsLe2PZyqA3qmg8SpBAEfdn+Xttwxm42k4rTFy2MaNpgtGSeSNcQ8woXJ8NF0
	 FQWMaWtvWh8X06VgQ/fiX9IuFPtoLtr8pVu8f0us5OyC5x+o9a2lne031eqHjguNSWX9O
	 Q4sSDAso03qMILXJ6bbjir0t0DBKu+YdHnfWj4IPljydjTHUI4K4hQd8hOoW6JUrFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luHD1hEH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3827A606A31D;
	Mon,  7 Dec 2026 10:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luHD1hEH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87BA1F00936;
	Mon,  7 Dec 2026 10:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638106;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=luHD1hEH6GdEA+SPca/x62whyJYlOyYaF5pVCqNhi7pj1JZI75JKoWHMtGIlosSJi
	 iVrvDEvfbJrNzqJ24spd3V7O0G45P2HXT3ZYycM3k2QkSIZg/WISng96oK3wtsdgUu
	 wb01cKXvRVcAVmA+GzD5H9XmrvDhNDPdx4ylhEknjsuyVPqc0GaVYSh8RTgu+Viwt+
	 SO0ttbW0AuTmlEzcRRC0O7X0xwN2NQh8LWjKZSTinmPJrcIEUIk0ksI4zB02Mft76x
	 cEmY8/xqwheTeTsQQ75q2YXJ5+AnvXxDvU9rT9T4QrRL8D97/xKxg4HJ95q42Ztqyc
	 Tz0L9bMK4T4pQ==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Date: Mon, 07 Dec 2026 10:08:25 +0000
Message-ID: <179663810544.3307.1480841670894854221@kernel.org>
In-Reply-To:
 <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
References:
 <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
