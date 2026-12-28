Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461668;
	b=jFwaJvbnUIVnZRPLKFEevAKMa0SQnf6B2NAuI7/ceOiCygX4Aga4PZ0EKwdYOCpM/FnA
	 rJXNRlCu/fAIi2+C9zNdrTkto1nLfd3CEMsp0ZvjE7YWiPGh/4NS1N93I0wt+HIWNKYS2
	 WnibGSY8TG7Mlc29SbFW8QP/yDSKzCmIAABPWJC7LYgyhA6KLyPqfMOId4T81bycx93IR
	 uLHV6tFZwI3hn0WsGEXpe9XLTdLFRC/O/tUrhFFBU38JlMhMJa/YbBeFZYOEAdgvJJuj6
	 i//+0DOZW8zL7umt7il7t0AaC7cStHspKMaxjl3cRSDsya8NxzXqGiu+vn/hb5rLPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kuHWG4rSGQ83UE8yDaaUCqMfeQtcJq7aodP6sYi+O64=;
	b=01J7lLgcVwl6OmsXEZO7MCZsqjeKhjPNfm5ccQPnw3IrmKj7Iig7W78FjGZxelc45pjF
	 ZNxzfixnUgsEYb8XUYqRKVtjwsuXQ/FKEi7VtPuqA40i8OPujcRsjqjV85R+AkPgHoh52
	 w1PfAksFAYCPmXj/0lYcLl1/ws25h2KycYloSR0utx3xEG5oA0FpdbJitFfqUnT1qZmgq
	 v9e/MzJ5HRx7WG/2iX+HRi6My1U0U7x4x+dN8j8aC3nXA3QLKz0mp3LZ7+Y51Im51G3Z+
	 iethmeClEH1an85ekyTfZkUnH82lQsSMfc4RzAtnuUIv9tNxqMCTLoQtuNKpBHsnOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nda7OhN4;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4232606A683
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 12:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4232606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nda7OhN4
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so8082682eec.0
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 04:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461667; x=1799066467; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuHWG4rSGQ83UE8yDaaUCqMfeQtcJq7aodP6sYi+O64=;
        b=nda7OhN4rT54Lw5eo/wgZI87FN3PZGJBxZ5AYgEd4YP/vyIKzEN5qfwD568h10B66F
         LG0ReZOb5nNadkYhRkPqSHurn3eSTXKL3yJIV0LNspHt6SpkD//dZUl8F+gjPdUAv5LH
         ubxWV3R5G2ofNSsnGgZkZ0AgQpeuLV4rorTDbPrYxNMdfl4osAvgVYZiGZQ+OaomCUTZ
         ddoz3jjIGYPF0QjxN/vDMbPqu8QkgVbfV5FJi499jdQVhnmCgjK0uvJzNRFnL8b6eORJ
         hk5zpDR/IvBAL/GAc1+qq35lejweZOV8j8G2kvEI8Xeg9Ekcp3CdP8lUwotghLrsJifp
         XZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461667; x=1799066467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuHWG4rSGQ83UE8yDaaUCqMfeQtcJq7aodP6sYi+O64=;
        b=asFxOrpAkmiKPPR+V1h1aat+F897PALeuIRmtmi/6KGpYRYpWQklT2ob860cq3NxKf
         E3gozdXcuifK/DXxBASqiuWyOD/w9qmDv8UjZRBO+1oaLq8MLzT/yuXUyQFuHiBnOwLw
         gXqKrY9VjudUV1IDEM/5+hi6EqRmbcxkm9DUpAoW0akjYYrpWFcKYqhMKUM4TeI4S5+O
         X3ZGuDs40jt4C8X6IoTdilr7XdASuvAmax/mjXW65Lg+Anv5Qsr5ld7s1jPojtYxeSix
         YXeYwT/GHsLf+oP71r4JD9GfyOZvMMNMJXCCIv7jKhNfWgEoEB6K6QQ01DaEdp8hksQQ
         2nQA==
X-Forwarded-Encrypted: i=1; AL+hErE1XmEMe7ODc/KyvRacsG9vhDxT3AZMUlXQFkNV+Tm6oOnMtw7M77gVBiEGWav3U4bTcUuyZxcVP/HkTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uESxO/chyXxwknc9ffwALMjiP9cD/MXN7xmIDzJwL1atsVO0p17
	tPA7nAyhQSXdb25zBmfGDa8yfui8aOFYJNdqslkcSHHx9xa35Mz6VTWw
X-Gm-Gg: AZFdTZfp4KsExo8/bIAKiazQjYtY4LOlOmXD+cjfMdjUpgUHnc6JECc6vAshdoQV3A3
	SQFLHo84r61e3UZntXSkDkiM9jWwSVE6k2smWgbvhM87slK0v0x0QfQHLQCJDCsKRfKGS83w4w3
	zeQmlThzR9zgWGZUx2b1EQo7wEN0vYNWlIvxVIOjvScXFj/6mHjb3klMoQTjZZkFHvoEksR/OFq
	nSP/5jfM9y6lhEMFxhSMwKnykKpZVjXN28y3khVXxmeOQYOByzJu8aMOJ7ghdg3OTfTwVAU/SHk
	c2HICP14qlFPb9aVSWfxOeVdxYgbMGNnadkVhLGHfrQpGus9J46KXWgnD2SoHI7DtRmHE/mv+xs
	mjLIbLwKzu3Vyj0rcrV2wi4I6SdXxL6Idl5vLMYqKIutsf3utqAoBmiZvQzqmEKrIV+ceET394i
	lLKDohQRLVChGWAslVUNaQBKmJSXoBTmKN+P/h7suwH8XRa1FZA+lMoQtmQ0C3x6Xs28aFdX7Ps
	wtLIpiARF5r6Ax3iigJPnoT40Kr2WMe/skPmT+rDzgrs2tB/umzKS7WVF40XxowOztap9254ChZ
	dwVo0Sfa2gdaxWX5MHIUB5GZWaXsRLtIvYS3xwDzFe9Yxl2G+qPFbwwCnXTgoWaT1D1h7ltM47r
	zMvuwzMnJrZEPkzzxaeJz4yu4kwtP4uZ81hlaXEjpWA2oooe9ID8=
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr21234919eec.21.1798461666779;
        Mon, 28 Dec 2026 04:41:06 -0800 (PST)
Received: from nixos ([2804:3868:f3db:cf00:3a77:d53a:ba50:e837])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm31172612eec.26.2026.12.28.04.41.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:41:06 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Alexander Grec <alex092lap@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: A733 CPU CCU: one clock per CPU domain?
Date: Mon, 28 Dec 2026 09:40:30 -0300
Message-ID: <20261228124032.860183-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v67p-gYPt7zi2Q-DGFwnDrpFfjdpnirUEkeDjqh73w0bjQ@mail.gmail.com>
References: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com> <20261228094136.3743207-1-alex092lap@gmail.com> <CAGb2v67p-gYPt7zi2Q-DGFwnDrpFfjdpnirUEkeDjqh73w0bjQ@mail.gmail.com>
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

Hi Chen-Yu, Alexander,

On Mon, Dec 28, 2026, Chen-Yu Tsai wrote:
> On Mon, Dec 28, 2026 at 5:41 PM Alexander Grec <alex092lap@gmail.com> wrote:
[...]
> > Just switch the mux to the 26 MHz osc while you change the PLL. I didn't
> > at first and the board hung, because P changes before the new N kicks in.
>
> That's why we have the cpu clk notifier that switches the mux over to a
> stable clock before touching the PLL. This is solved.

I'll have another look at the CPU clock notifier.

I'll try keeping the mux separate and handling P as part of
the PLL, as Alexander suggested.

> > boot0 leaves the PLLs on here though, so no idea about starting with
> > them off.

The problem I ran into was getting the PLL started in the first
place. On my Cubie A7Z the A76 PLL is off even in cold FEL,
before any bootloader runs.

With the PLL off, writing N updates CTRL_STAT but CTRL still
reads the old value. I got it working by enabling the PLL at
its reset N first, then programming the new N and requesting
an UPDATE.

Since then I've done some more experiments outside the CCF,
programming the registers directly. I got the six A55s running
at 988 MHz and both A76s at 1014 MHz. A dependent ADD loop gave
me about 979 and 1010 MHz respectively.

> > I can test it when you post it.

Alexander, thanks for offering to test it. It would be good
to cover both initial states of the PLL.

Thanks,
Vinicius
