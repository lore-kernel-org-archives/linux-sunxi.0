Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283516;
	b=RofJWHohiDg21+eBEd9k8kvkO88cP2ZCorCd5alCmZuPZUoLz5JLzQ8ZOoK169iuWae/
	 JSuIcEaivEnJ2tUCXcB6qMFsXySg2O2rwErOWZLD39O9Paks2j9vLuKOEJxzVy0z27BZ1
	 0K5N7VWCm9wgOec5tw9Jjm2FKDFcBXFA1BrVb0j8OcwI4XE3EoXWsfIadfMcl17WVpMlb
	 tZs2K3bXAnWmAA6ag0/8vuoGFsNPpClGehMsToYrjkfen79gXCSmP+0u3itu3EKONMPVW
	 HFItbJU56Kx5E9i6jOp/2bZ3SrGvNql0/+GeLhDUkkfUTyazM0cl7FOHlP55XiJqS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
	b=lo8ILLE4uJ2n132Rb5ytgIL3fW3GLSL1g/ijeWLKrZZoGRR1U2Kfqwta1Vl0HW4dnKTG
	 1jGfGtA1lfRS/ReBqls/pIwgcwCY2eZpSZI7Z03rdIn13uJdwxz7msIhFPlqYkKt3Xb5e
	 CzMtN0PsSDkn+LT7I9BzLpGbESsV7Jcu1qxeZNSLrbV2LPqnG1MEybRk7TtMYL/eXxmgp
	 nzCTwzpocw6mdWC2kco9FPg/VW3Hd722d+e5iNEBov+7a8DY4hmL7bL4f0yDkeW35bkOP
	 uIe4aztyRZql6xKkm/mhvMWLLkcT4zvPXZpziridcZ7m9euV/QVYOwJ5IdKPyJiPSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QveFuk1c;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF35606A321
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 21:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF35606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QveFuk1c
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7488eec.0
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 13:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283515; x=1797888315; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=QveFuk1c+bFbXULL9Pjhz9x4LR/P4P9D16W20x8fJkx8pWjY80BqchvwFhVt32Uywk
         BzMii4mCfxxbAQ6Utg61lOEPFDP8wLs1hcqCJo2Ap5CdAjvb9RMxeSYu7/SXaNDqIyMl
         mlH/H968Wa90ssDLsWgPaQTzNKwTUfbGXboDszciC01bH+JVv1m2sfRYzf+WY7X3PPm/
         R2QztzLAAuTL6t/C/vNHinUmkjyO3xuvxpQv77IksDO2msmC95iT1w8wPzFNwaC6Zbo/
         H5t+qI/EqTCz92bu1+q2ct752CxtI/G1Rd71mMcAt/1XvZfYUxKWGvYL+d/+qH+C/hAk
         Q5Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283515; x=1797888315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=zNfoqfBzPnEAMd4t+uuqaf0NkMAd044XcTNlOaDxKMVtuBZ/iI4eS++6goLugn12f1
         HWkJuDkVArgjJIiiCdKX/f6D66hUjJmSHi4fYieDomjotPzkdCh/ngY20ubM2Y82a/As
         ylIxygBUv4tlkwUmmC8wTy1/aXuG+VPOyDIx3blJkH5O0wgGqrV8IOqKL28SQtvcYaGn
         Z+NjUbw1+gOvtBR6/N5RBCbF/RWcVPiLyryuM7qx76j5qyFWGwlbjPUs37DnJnM2gqNz
         YC6yC7rHO14aEkOgWt7g/WSy6PixpJ8WA+wwR4r0gjyJSfCR9PEwtCrXkn+MzryFpsEz
         8f1w==
X-Forwarded-Encrypted: i=1; AL+hErGNh9Yuwfg5Ujr1vu1VNENzL/wI/HD7mnsdzHSunAWYQKTI8fKAXja8Vlq5aelgoLXEnh1mf7Clrioutg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2a/VNBzCWUct/nKquFsrRSJKbYiUrpfyV8T2Z9Yeyce9VN2cF
	zBYUC0ZbbgslGuvDU7yztZ4ovI6s9LwFK3/pic4uKFybn61fxYVdhjIe
X-Gm-Gg: AZFdTZenGpbil50vqUNkyq0gY7JkUdBnul7uPe4TO7GrcFwcUtPKtuTlZtp/BxodaAB
	WF07f0CdqcGIOcOh/KvLBzNBMkxcbBSybrdUwC9UQNSMOhKegmjzRo336N8rABvAamQ6XtaabO3
	Igm2/kXO3a5l2eVeMRS1++N1+2Yh9e+uhr+HOzaJhoSSukokbMTa1S+aY6I6K7lrQ7hUgG4tgVV
	mqXft3fF4je/krorTMWV9Gw00LhhN5xnx3cwHLshYeTvsHUxs69RtJY0ANBYeItHzZEUYkQJUlB
	G+//mRhyyC0vjf8BoX1Qh24ldiA2h05z/tiTz+RCVq8gBp5FNlj799zqyk7IW7fNkWBHYB6zTMl
	OMuavpIPOQ+Noa1ry2E5olK0rkjrpj+UKZmQHhSIdAYUvFS8u82aG+n/dkMeqTLA05Q57WH5NSx
	olb2kNs0KdaTsq3PYr+zq5IrJ8KyV9Qh/LVWf+wWvc5Ij7Kaz4Ih3ev9ge3GiSfYSFogkBw/SWv
	kcfJRI4gQISm66wgnAanI4+cWpjOCGR/zBJGM5vSSxvfe1U7R6CTs3uMlmnQ0YK2T1VRddyWS4Q
	aOgeDxW7GWeqPiKJj2fOImB3rmOq3pQ3Vdhsp+Bpv9omWY6wENj/QPPyAWFtGt84tvdVHbNey9x
	uPavab3SqAqqyodMkATWZyA==
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr440232eec.31.1797283515032;
        Mon, 14 Dec 2026 13:25:15 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30827605eec.28.2026.12.14.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:14 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Mon, 14 Dec 2026 18:25:13 -0300
Message-ID: <20261214212513.6929-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 12:31:19 +1100, Alastair D'Silva wrote:
> This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
> A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
> and Radxa Cubie A7A, A7S, and A7Z.

I booted patches 1-4 and 6 on a Radxa Cubie A7A (V1.10), on top of
v7.4-rc6 + sunxi/for-next (c9700803) + Vinicius' sun4i-usb v4 and the
other A733 series this needs.

- A USB 2.0 flash drive in the lower USB-A port enumerates on ehci1 at
  480M, with no enumeration errors on ehci1/ohci1 and no
  clk_ignore_unused, on 3 warm boots.
- 150 ehci1/ohci1 unbind/rebind cycles: the drive came back at 480M
  every time.
- With ehci1 and ohci1 unbound, mbus-msi-lite2 drops to an enable count
  of 0 and usb1-vbus is disabled (PL2 reads low); both come back on
  rebind. So the host controllers do hold the clock, and 6/8 switches
  the port's VBUS.
- PL2 for the lower port matches the board schematic (V1.10, page 14:
  USB0-DRVVBUS -> SGM2576 -> VBUS of the lower USB-A port, whose USB 2.0
  pair is USB1).

Not tested: cold boots, a full/low-speed device on ohci1, and the
A7S/A7Z/OrangePi patches.

For patches 1-4 and 6:
Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A
