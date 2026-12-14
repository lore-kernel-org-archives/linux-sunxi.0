Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245638;
	b=SazNjrfR7Fdcx9TXWm6Rtr3mJZz32jv0JEDDotNcAHJXQucoDVyylV3ATwsMrtjlVyJI
	 ywDFbujaIkDionbJqArNZmE/KaUDON4iM08rbryZ6gj6fdk+iLGs108K4nUF93vsLxlYi
	 8HQQ4HFs8nfT0pKCAjW16UPa9zZLZtS7WJwZPZL+xvQdR98qsQbVv0CC354OcQR/EA5/+
	 bsK+jzDxXMsmLcE6b81+Zg6YAXa5kpgVCyOndFQVzqMvjaVt6FBHigvwWFvz7yQxIoHpY
	 /sMIYhyv6LRLCTk3Rq4rwZMd7mbAHw41yQeJf3Rp5VykVPzqwzUDeudPjrGFwqqX6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245638;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KyjIY8dt3+0tyvZogJZPDQ9CtLhCt8W/pYVG/asGfzg=;
	b=skJ4T7g/j/mdVQNosMm58X2p3KKNm6Io9pyS4gAcxJr4YzOBZT3vodgZXgC/MhEBppPC
	 pHTmXUcR1vNcSJkwHtLy/L8lC1T3brkbqz72xps7uA97fkDr9fifNtDMLIM3JLwh/1QVh
	 toh9zhciVx2wgjuwlE+EIdmrKUgrTEA4jnT8+nl4JfND+GP8UlxzupEYnG5qvokcNt9tG
	 QSPgksTKEo5PdvVIG4ZiEHxR0x11mIbRM4CpMvbQTBvRymxUNv0Du6/JDjFSrwCNbUNP0
	 PKxiyT8+5jhYZXV3hdsGsA3krgu0BHTWyvOkN7Yyt6iDBGoBTSKshX9DrtpnUkk7PdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdFrsKWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E81606A31D;
	Mon, 14 Dec 2026 10:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdFrsKWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3A81F01564;
	Mon, 14 Dec 2026 10:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245637;
	bh=KyjIY8dt3+0tyvZogJZPDQ9CtLhCt8W/pYVG/asGfzg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HdFrsKWo4vyOH8HLtXHa7Z2VU9rLPqYgrjrMvi1oECtNbEHaqTzpp/eOozdaHd7QU
	 PgitCzoQ3+nwg5NsjTMOfai5p85D7vReL4Uw5yLlnKKmPvMih4qtR9GL/2ObdcbpvN
	 GfQAX8U9qkC6/sbnKzvws+irKMhh6tVlXb8+mFV9Fjd9NO8tf05IgJqHQ+qaQKSbPq
	 rAwIu7z3RFStMZi6eGmcZSVSokK06mt7w7g/NdmGkcV4pfpv0on9AY/RaDJV6Xx62x
	 1WSs5CIKluFMIm6E6F/EnWcUtKTAoDTra3mLGDulAG7nttFiCCI2H0EZaohMUD6U6H
	 Gw2k/K3iLz4AQ==
Date: Mon, 14 Dec 2026 10:53:50 +0000
From: Lee Jones <lee@kernel.org>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>, Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and
 bounds bugs
Message-ID: <20261214105350.GG4353@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
 <20261214021032.2367687-1-jassisinghbrar@gmail.com>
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
In-Reply-To: <20261214021032.2367687-1-jassisinghbrar@gmail.com>

On Sun, 13 Dec 2026, Jassi Brar wrote:

> Applied to for-next branch, thanks.
> 
> [1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
>       commit: 9cdb12c0225d
> [2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
>       commit: 8fe25d747b31
> [3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
>       commit: d4f6c94319de
> [5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
>       commit: fa59fd7d2997
> [6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
>       commit: 88bdd31b74e7
> [7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
>       commit: 41cdea157165
> [8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
>       commit: 0621adb3ae25
> [9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
>       commit: 44e07978690b

Lovely.  Thank you Jassi.

I hope all is well with you and yours.

-- 
Lee Jones
