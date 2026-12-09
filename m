Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812865;
	b=R55r0E7uxFGz6vGq9nG2glsR2TGGpvj/c2/YF/rIJFgklo96DO1XpIvJEEFSQGzTt+SH
	 4jyPI0Z774kMXVA3OuqGwJHVMsNRjyLGj4TLA2XGoYiOxfiNNprHDKF+Yj4xfh/38gg2U
	 O523Su7iNSH104bbxQjnrmM9ZVtR3cV8CC4kJ2L1nWD51ssqwfMw+tKs2t/Jo21kb0EES
	 AHsAdB5piyRH1mN9MLKNQEx/i+DQtnHGJ2MHofuRF+r/pkNMWz3atFn497WcsmYLXZdlh
	 BN60jRoPJXxL0XO3pVwP61b5hcjGqLufqMFDU5MKYosrSjQrmnSwdh0RGG+W7A+oSXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
	b=YF2adc3CFoGdzddbYuctyEOM1C+9vMcirSZXc3PeAFJO8cTWqWZB9I2vl3AAs+IH+gLQ
	 Uz3BAINrw/QO0565zEPxH4n5VA4kl9alLsEOMmtonLfIGP/q3i7gOd95G2KfzYMI8wkoF
	 RZUfjG0o1HbXhl321Rxc5J/6nyAjwsUpHc9cFiQVlEKxqFHKuHxw1aE1rGUWemA56mC+r
	 71WQ9pbplKlAGlPNIOLoaTezKhhJ/dKnmcCoHshi0w5f/zATd1X+xv60gbwR74GoaF5yN
	 SeKxYZH+p802kw/uh2fuCYM9lEeDH1FfPP4LnfX/a0rMV4CTO9HQ10iHn9u3ora5sbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZFOUu0S;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432BE606A32F
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 10:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZFOUu0S
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so1166370eec.1
        for <linux-sunxi@lists.linux.dev>; Wed, 09 Dec 2026 02:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812864; x=1797417664; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=XZFOUu0SU9VK2G1q54SoKSmFJet616bEAQPsDYDBS6usIlMf1ZhXYu4N3AlVG+OBmu
         uoPhl18YLBLbIyKw15G8ES9pzUxCZA1p2Ya50Xp+1jdDEfr8T6ZFRjf1uVX3ytLr+35h
         5WAv+qiRePnCt89ZgqatMUeAbcW6BZmMnkdL2FGEQFcb7eHQKpJXhplwxiC7RgJCGFr4
         V6uHjB/tKeOGOvrC173uIeugxCwpX+N+bZ+hQaMzvAdB0os5X/3+t6J2oCK0E5RdmLPC
         i2zJeqBH4+p3eKG1JCAJ3UmoXHycNYS1RCBPl0sD73HnK4+P2q1idWW/Hg3aIOiW3NmJ
         Gt0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812864; x=1797417664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=zVYqoiHDFw57LvDyuR3nnqrMUU1c08qvYd207GpCz5Rzh0qpAlnAbdb00uK6pwAx19
         lNOoWQLlDMg0c/x2vma4v1psniIFkYA2dcnHuBFXKn5+JijfXOgvZeLXAmFmSNFe7o62
         a/QNVIADm3cpGLBGyPtCRrt/fGV2NbaRHxe2h3fbOis0w6l+IZ86wsDpsayt1UTQSpk8
         yERpf0TfUsseczOoCB7K0UfkLT6FLusZmCcnM+ztS0Pe9Am9UwKo53nlK0rbZmWzOglA
         4ROehUKr4m2ZcHZr45UUyFg546XPkQpjNLvsmOyFMAsMDks1IyVYADj9eUe/s9u9BOVo
         rTmA==
X-Forwarded-Encrypted: i=1; AL+hErGm6a2C9i8LUZlbnr0dS7Y7axew9HeUyl+Sh2aRBGX6ZfWpRcvkvvhAqg0ub4wvj3J5rdrktPwPaprahQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z80vSberxnYRl4N9bklXTXqpHLyrx8MWqq6Q5zo8WK7p7kDTig5
	uK/GlXh1dDNPhr0c3gJJ98DlgdN895nHg7gGvCCdQrbzqxOGYrMOdmUQ
X-Gm-Gg: AZFdTZdnKfmIvr7uK7Y25JLWanz+RbSG9KExkF2nyLngALcbu4TKBzoOCxJNkzQXW5q
	xShdV+qifjtkxZJ2bYWnovyxbK93Ciui3EtQiGS99D6M5iPahyiq/gHwJ1U7MiVHRY/nk7dwSXD
	KV9nxLamDSgJoM7xKISWLaHTO3KQDxaMw/Ft6seev2/JNI1xZGvmiqDTjnw8CljNgUTsMzUK5T6
	CpGGM/8igvqas6kVHpR8bNrG7qm3RQeJSiG/oKJWCxf42NNEJQCeTSgXBrz7WcgGLMTmSpseb4a
	3anfed9VtPeP5vSQydFm/LRB1H0piO9QcNRsAjWGQKmzp//66cbqcdfGyd292Ln8W1NKovqvmlu
	GfPYoep6lolqFuyoNdqNbnWHrMjk++QEczgmhP5zF0964H5J7uI2TeeRGdVAjt7DxOB2Cs5VKl6
	Py6F9hSdXhmfHWJ5n95ltD/ydyzmq+yZN7zh3ERRQn24WgIO5Ft/6Hk7jz7uBwDcQ/656tq1eDg
	StVjID33gFsj7sW9wjWkjN6IF6tVVRMyJBjFSI1GNaEQkspd5YABRPrjkmxNnyslwmlYuG6m4X9
	TGzV7v87F+rPesY2hRfKQJrIfFhCLqvAXK6ocy+AmXxwLSBRGtLiajz52gE29BD5h516p2UOD2W
	uidbGUrSAY/Grd/cJKk8FOSV6UKQab1EtVwK45mvuvDDix8E=
X-Received: by 2002:a05:701a:cc84:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5fe84d2b8mr1632112c88.22.1796812864008;
        Wed, 09 Dec 2026 02:41:04 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:03 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Wed,  9 Dec 2026 07:40:22 -0300
Message-ID: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible while retaining the D1 fallback.
Patch 3 enables that clock for PHY0 from phy_init to phy_exit.
Patch 2 is unchanged from v2.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix. It is not the v2 series as posted. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, and local PHY tuning. With the required "bus" clock removed
from the test DT, the PHY probe failed with -ENOENT, as expected. The
USB1 EHCI and OHCI controllers stayed in devices_deferred because
their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. Alastair's proposed A733 USB DTSI also
needs the D1 fallback in its compatible to pass validation against
the revised binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v3:
- Require the third "bus" clock for A733 in the binding.
- Keep the SIDDQ patch unchanged.
- Add PHY0-specific OTG bus clock management.

v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
