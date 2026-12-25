Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798206859;
	b=5X8Izbel4fH/m1uX8ISRDFSsa2ICZYYPkg4Fk0cAqZtUqmYCwYg1lG8NT3tVuPBU8PC2
	 aJ5ZUsU7FGZQ68TmaS2axaXB/i9x1HQAhAujSlrbhikOxvb4W34xJj6wpZJBtGtc+zAUB
	 1GiYJr0Wc8IPGxMqAUVnsZxZHP5+BvnGZgWMImttHtlSjLALx2uMJ8ZS1t5t1DS9akWzZ
	 3s1G6w1pLWisjVr9ExQB8YnHEBxA9HN7OCHJmcyzE9BH6X9G53Kigx0Ujb28LCiygqte6
	 h5DH+B76W24VifdWlgjOMAQBKxV4YoJ5T4YNCfWtQerZZrvyPWrB7k681M1Df0/dfVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206859;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pq+n7uyBCiifG9YiH8Wf3j8ymsof/29wk8oamKNIQyE=;
	b=3FjDePsceVaCz+HRFjwO0N9QQiuXUj9G+cG36iCGaZVRloZududl/gATrCDZyryVlQ9Y
	 Oj8F4dgxaJB+HNFpkiumyojyqUkOyOl+L9Kbqh6dPqXYXDlNya1kVe0y6BsEALfYz6A4S
	 MIvOBkuWHVGCgQQG8/qnjFvgsF2jnxKMCybA0N1EF2td87P5q1SpP5bEVvjqM9wjxRk7R
	 QAJ1thI3a3Net0ve6LsGw93oU+fipHcwmCiT68iQ2e7ud6eWflkoiMmTxvavqHWULFhJW
	 OuHmjO8fhucFe7PX0iwPlANYJ2fCB074dtZABN4156vg/iviTi1O+e7YI9M74c4nMSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWSyGbZV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ED0606A31A;
	Fri, 25 Dec 2026 13:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWSyGbZV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798206859;
	b=zj42DswDJF3XJwJhAGrc52EXu0w2fepNb0R+ZeJvtCBWrLt78350uYT17ZbK4Klk+L2l
	 kqUTUHho9WdFsEMpnvEHbyz1buJygDuM+ZNvrrIqzZqWez8r+2AB8LRDt7RZz4hSg35Zf
	 EUecsiiKlNUNjrTvwBc1cjnEOEYwrDe3aIz44/1NWqSZxYS7ic/te+r4YV8v/V3/kGC3x
	 5ax3qM124rfWBq3n0vsvDFWOffMK5//yEgX6FWMSBZqGfKgS4xMW2LH5TnmDdPt+ph65a
	 qJ53xDoFq0/Sb4uVfgwqOvDgcJoJ7H8K3aE/ZRSxtDiI6AQLr+FjXH5oGTc2WZQ2hrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206859;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pq+n7uyBCiifG9YiH8Wf3j8ymsof/29wk8oamKNIQyE=;
	b=jSAdDgaRj0bKzjSZftLHAnkBUqgPL9EdMlBIX5fss3oKA4unM5EoDSn4TjlpL+LkhOwR
	 xt9B03Aoqhwh9bG+pEYDqNc2Wq8V8iaCefd9ttNTrvh3iuD0QePSZozGQLlcs0SXWSfAT
	 YYJ92+bsjfmuehAMkqDSVMUM9YxOE74NjV+otF1/QXIwQtSWJ03vuHQbCS+Q42Ra/QqCf
	 U4NvZMVUfSFy6Xv8ar+choZ0P7iSbqpc5DQbFJhdKe9Ws7VjzGEMq7rynUAced3JMXPFc
	 KSV9bhPdahhSPdBEqY5+QkygUjfllOixdfeMgBB4d2paoMOjR32m6uWrcEn+tVILhlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0A9D1F000DA;
	Fri, 25 Dec 2026 13:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798206859;
	bh=Pq+n7uyBCiifG9YiH8Wf3j8ymsof/29wk8oamKNIQyE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oWSyGbZVAqjnGRMDOIbizo6b+mSmIAmFjRqtCOWErWN2lKxS2VKcFDU9O4nxPjcLN
	 F74esa1Fd3viWSqDwnX+WFP49xZomyiAGtRNQBqFLLfytCDwKR0wlZ8pqlFuM/AGVb
	 1CXGnr5rysM+AIx0AIHqm90+eyjgK/zRpqI5hvOX3+BEoCv4sOuHvKlFJtuZZIzRjd
	 AMv9W9nx4W5whaU9BWGag+RhTB6PjNTq1aaaVbsIqPR0kc+35BZWuOTzYqGGPJ3RxO
	 SkyMTnYiJ6hzKQm7knV5gfO4zCtZqQhWfYZJhJqyr+S2M9ly+qcLXikCPksY+8tbGg
	 5EOezRB1S4+nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31093579A1;
	Fri, 25 Dec 2026 13:54:18 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Sat, 26 Dec 2026 00:55:28 +1100
Subject: [PATCH] phy: sun4i-usb: Check regulator_is_enabled() before
 skipping VBUS enable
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
Message-Id: <20261226-usb-sunxi-vbus-fix-pr-v1-1-7367da0c100b@roadbobek.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBsog4KuEi3UxpoWFk5GIN09q
 +XH4/0JhAKTQF8kCHSy8OYz6rIAu2g/E/KUDapSba1Ui1EMSvQX42mioOML94Cm051rtHWTdZC
 /e6C8fN1h/C3RrGSPNwb3/QAj6D/XeQAAAA==
X-Change-ID: 20261226-usb-sunxi-vbus-fix-pr-b7a7f3acfdcf
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798206927; l=2354;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=7eEXPGnmp7M4YWY5XViPxA/SsBEYj4tPL1yKcGKddcM=;
 b=tum5Y+ge9X3MkjT5HZTyBW28CBx78QfdLDttOCmSTW7JFDxt6PU805Gp+rDN1Zyz9kYNjKi96
 Vvv7HnJbyagBoKBdcc0k5C9I9Mc996pZ3wF34poGHeD1HSEAdNm2ZJU
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Reply-To: admin@roadbobek.com
Content-Transfer-Encoding: 7bit

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

When a bootloader such as U-Boot (for example with
CONFIG_USB_MUSB_HOST=y and CONFIG_REGULATOR_AXP_DRIVEVBUS=y) enables
the PHY0 VBUS regulator and boots Linux without disabling it first,
the regulator is already active in hardware while its kernel use count
is still 0.

Because our own VBUS output is driving 5V onto the shared Micro-USB
VBUS pin, data->vbus_det reports VBUS as present. In
sun4i_usb_phy_power_on(), checking only data->vbus_det mistakes this
bootloader-enabled regulator for an external VBUS supply and skips
regulator_enable(phy->vbus), leaving the regulator's kernel use count
at 0 until regulator_late_cleanup() disables it and cuts VBUS power.

When data->vbus_det is set, check regulator_is_enabled(phy->vbus)
first: propagate any error, only skip enabling for external VBUS when
our own regulator is disabled, and otherwise fall through to
regulator_enable(phy->vbus) to adopt the bootloader-enabled regulator.

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Fixes: d2332303efc0 ("phy-sun4i-usb: Add id and vbus detection support for the otg phy (phy0)")
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0db17e..c974a45d7db1 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -470,8 +470,15 @@ static int sun4i_usb_phy_power_on(struct phy *_phy)
 	/* For phy0 only turn on Vbus if we don't have an ext. Vbus */
 	if (phy->index == 0 && sun4i_usb_phy0_have_vbus_det(data) &&
 				data->vbus_det) {
-		dev_warn(&_phy->dev, "External vbus detected, not enabling our own vbus\n");
-		return 0;
+		ret = regulator_is_enabled(phy->vbus);
+		if (ret < 0) {
+			dev_err(&_phy->dev, "Error checking VBUS regulator state: %d\n", ret);
+			return ret;
+		}
+		if (ret == 0) {
+			dev_warn(&_phy->dev, "External vbus detected, not enabling our own vbus\n");
+			return 0;
+		}
 	}
 
 	ret = regulator_enable(phy->vbus);

---
base-commit: 666539eecdf4db623f5e3c3e55cf9f2dfad24aa4
change-id: 20261226-usb-sunxi-vbus-fix-pr-b7a7f3acfdcf

Best regards,
--  
Bobek Brzeczyszczykiewicz <admin@roadbobek.com>


