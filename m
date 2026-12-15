Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331927;
	b=BADa7IzlZxoOMMTm3bkyY09mGQHr+D7P5V+ycHFjuLAGTAZmLwlTgcCPysuFjkpQpLUQ
	 /rNoekIMwV+E3mK+/tMj1dk5ThX+ptISVcEn5GTJhuUMxGxQD8N0A2vJUINEfvLMpQSIE
	 5duFfAEOsRPt/4bPVrERABhTGLXyBprHiQsFZLDrMnAsJKrPGbG2p88WfuOSOjrCpN1MH
	 f4lObM43j9Y5wWWBFPCyfqnThmQihWFIoZ5C1+pXjz0JBfR5TU7VyZUutNzsNFLRa58Z2
	 vrOcgM+AEbkDpXXe18NAwL2PXIRMpVOSG7hQq1RL5LG17jldo2q0AFQW9K5lFJh35yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=GEPjjuL0bsWsKiyQTYsuKwG2OAdHOFGc51cQoOWj+qBVgh+opTAJVVy9L2NZ6ak8x70o
	 f6ZNJdy3mEbuW8Gj0jdGREbF0kFchOGsY6QjiUrAqol26pGGS1iVpTUbp8oQ4v5vfVfRD
	 EVgJJUP5YT7aGaMurBAEqkiS2sjNx4TaOpW1opVfk5A+nCjp6k5mpiVIQmUyngYJT1mf6
	 3MRRmzsGeKby+kRM3t616z1/2fbV70KliI/+flrXZPKMBPnw6bew5C+NAmXjqZTKXZ308
	 JiULrGOHv9xrhUOk/6KnjIo1zFSX3ADbTOBfv5e+X5ySrbAxZ5KexlOZVTITXgNtq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xeun2cFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63149606A31D;
	Tue, 15 Dec 2026 10:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xeun2cFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3EA1F00936;
	Tue, 15 Dec 2026 10:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331927;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xeun2cFLXSk/L13rrujF96xLiBZsNJLl1FKvXuFyoh+5NOZpEfPX+T9Ad+eyjjlXq
	 39kfBeK0GXhgVZxcVn5CxCbK5Z80Ryx6Z8A3rm5MuL+u6rQwr4f3wJsrvuNKaXo8PL
	 zQFGubTq0qV5oWivbMXjkUCabxZ8Hi0LwMnTLPvPknmxpJd7HjCpaFJTXjHj8uBO04
	 sjqah2l8iMoYP/6D2z1SDFJ6E00GEw4iL4Lh7B72mGbF/4if4RD9nkvnl7PJJyiWmc
	 GJLQzCG6zZaWoeF1LB6N89zPNX8CH4DEV5cd+iob2p5JiX17G2pIKXG9lqIQ0BtwMy
	 7RHe+MfDopUFg==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
Date: Tue, 15 Dec 2026 10:52:05 +0000
Message-ID: <179733192557.3294.10962987771671125039@kernel.org>
In-Reply-To:
 <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
References:
 <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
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
