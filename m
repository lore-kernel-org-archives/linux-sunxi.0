Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901194;
	b=Jf/uqTOcqDytNluHdquYDVh8uzdvUJvTduq15O5xridyOVHIy6dfBkMjHiKJqoGIr2si
	 h0BqrjIuBxw2rJYI22F/cd7PiN9MomtJttXBc3xFL7tJFcJHKNrzHmY6enYlXj2/fea/T
	 v/mJNnX3me2s61t4mHMYlzVJk6rhARsCLedUYWFLE5l8J/GqhZa01CKauwQuwI1BoScmh
	 AdMRDx+7MondJkXDy7BLTqSR2FHvxdMFUBq80H+arG6avOPp/UbToNS6UGKPSRkrw+9la
	 zXUbRFwOAUY8LM18BStKzy+rqWqoIMG3g2O+D/cZyUwYzmfby3G5Jh+bmPsYfQ551TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=C0lrIX//TY5cNcy0/iOlqrUUsDl74LJNr3FksmxWyHnAAoAT7cRVbMBbpQw8XGhX65dp
	 grPmpfyAolSQctEP62f7jf/nmudQavbqa5XO7dJs/7IjX/T1RrtOOfDsXd/RnwrPoNTO+
	 UdEuD9J/MJH5vmPLwp+mmv5vjUbkWNuOatwVSxZlubGDe7lr20aaQCG6JXYPUhTsVX3Ti
	 QoTmpPwcKxqFTR8IsuvwSaOIAX9cVaFQJsI3YCMSk19fVzHX0kWJeGBSXYBUy3BsXcC+M
	 B9F9oJ5Bu3TPBZzqI40nZsUOM8YV4NdqTZ4w/98APi1rYbF5SYFJE82Vi122xfNWsMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYAx5mdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AB0606A32E;
	Thu, 10 Dec 2026 11:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYAx5mdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1360E1F00936;
	Thu, 10 Dec 2026 11:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901194;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYAx5mdSbdJJMwkTXXFnlLbdS5qotBFBxDAtY9/XGTqbZqcfel2fa06dw4uTpcgtq
	 P9azk3H16UTqsm7E+krwztcFgLKzEffMfzAUaZPvyMLqnXoK+nkt9LDZAb9i75NoLa
	 MOapCYCOtnx+zSRQllmzAi5PVLTRXwZuYOd7y4+/pOurv0HAQzqRklGoW3A8cCtdj6
	 SmCNazsdTF0RJI3d1i3TOj2L7ZtWEg7zk7p5Hd6vAp1oeCD13bHbZ64KRVvRl3/HSs
	 RxsipR3EJ9kWXxnAur1TUfnhzhLxqM/AWYEi5BNJ8NqP0ypyF1t6N3LVZkszEYmenR
	 GHPLq0UT8EyOA==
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
 Jacob Keller <jacob.e.keller@intel.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 0/2] net: stmmac: preliminary RXC gating fixes
Date: Thu, 10 Dec 2026 11:13:12 +0000
Message-ID: <179690119259.3307.4563272471165147975@kernel.org>
In-Reply-To:
 <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
References:
 <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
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
