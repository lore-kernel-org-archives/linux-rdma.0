Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924464;
	b=w02XWNn3VTod327X9qHv2bQLJ2LItA3rnoaS+p0a8bvVGWpRyEHOIhlOhhTLfoZlP/JT
	 v5dX0OU4Eyt2gPFUzd84E9p1TTkn6IAEMlVDoOZwd1zMdh1fcmcVLhR6T2fYUt4kaz8iW
	 ISR/7ThX+3D9C7hI3TPW+IIkgMSguKVxgtIyVwCiPWgTBWQ31MMruEmkt51z39lRWiO6m
	 xRRPGGn5lk+AwM4cQikZdzWzsda61dG+phsxbsT3HmbsBs56vQlacz2Qf4IilQmFkZbWG
	 JK5p9pdKNDE+VxXnrLGFPgNyIIkVQAP9hLHgqyTC46n5BHz766rZU7f9VJ6sNNYE7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924464;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5bEVXq5h9Jvy6rtCwtzW8uDcVl79jUgE1c8hhne/D04=;
	b=LK3yflEVB/8JcJmsshNRT13oyCXxU6/S9MUqiXOARet7OcOgFagTJAoOQ7I6886RJdkK
	 jxfLD58iD/nIwMj8P7bc5mPtjCDlOUMo7CwanP2L91JzF0DMDbEZ84vECuOwattHdHldm
	 Ng2FDYSsZqVCeKAXt12nMTYhAJc2/zS3Qmji3O042pmEQY1N2S/wqUILwaopbUkCv42L9
	 d8jlsNXnVVvI/puzQVfcrxtS3OyclIxl7Khm+WnIQ3Oj5xVuyEnjxSrZr8Ei58FieJTr3
	 oRkqMHPgtInCjo9oitDaEmToX6QojbZ5/fUSN+d2lNKBmhGuYgedmpvEcl8gDv2ETuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nikjqy42;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88E28606A31A;
	Tue, 22 Dec 2026 07:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=nikjqy42
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=5bEVXq5h9Jvy6rtCwtzW8uDcVl79jUgE1c8hhne/D04=;
	b=nikjqy42IS8ijpAG6PkigqGP13d0TMA2yBEFIjSAtrM7ai/iyrsivNMnlqV9b2
	PahYqDod7Em3e/2GMNhH+tlX3UBuvpH8iZp2i1AT8aja+A/UOwOouL/GUCOC/d6F
	BZppX37yUqzGhcQWyvMtny/ne0MvtpQPrMnDTIX/CmfwQ=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCn3xplJipr9nOMAA--.48876S2;
	Tue, 22 Dec 2026 15:27:33 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wCXflxiJipr1p4dAQ--.38624S2;
	Tue, 22 Dec 2026 15:27:31 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] net/mlx5: SF, drain fw_reset before teardown
Date: Tue, 22 Dec 2026 15:27:30 +0800
Message-ID: <179792445089.243262.111644908968744070@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgCn3xplJipr9nOMAA--.48876S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxur48Xr1UuFyfGF4ftry3CFg_yoW5GF45pr
	43Aas0krWUJ3WxWr17Zr4F9F18WayrKwsxCryS934fWrnrA34YyFs5tFZF9r15GrWqqry7
	trsFvw1rZa98tw7anT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUjLvtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUh+gAAsv

mlx5_sf_dev_remove() invokes mlx5_uninit_one(), which acquires
devl_lock() and mdev->intf_state_mutex and then calls
mlx5_cleanup_once() -> mlx5_fw_reset_cleanup() ->
destroy_workqueue(fw_reset->wq). Unlike PCI remove_one() and shutdown(),
mlx5_sf_dev_remove() and mlx5_sf_dev_shutdown() do not drain fw_reset
work first. If a firmware reset work item such as
mlx5_sync_reset_reload_work() is running or queued on fw_reset->wq, it
attempts to acquire mdev->intf_state_mutex (via mlx5_enter_error_state())
and devl_lock(), deadlocking with destroy_workqueue(fw_reset->wq).

Call mlx5_drain_fw_reset(mdev) before mlx5_drain_health_wq(mdev) in both
mlx5_sf_dev_remove() and mlx5_sf_dev_shutdown(), matching remove_one()
and shutdown().

Fixes: 1958fc2f0712 ("net/mlx5: SF, Add auxiliary device driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
index 4391ef0bab5d..59bb04f62739 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
@@ -5,6 +5,7 @@
 #include <linux/mlx5/device.h>
 #include <linux/mlx5/eswitch.h>
 #include "mlx5_core.h"
+#include "fw_reset.h"
 #include "dev.h"
 #include "devlink.h"
 
@@ -96,6 +97,7 @@ static void mlx5_sf_dev_remove(struct auxiliary_device *adev)
 
 	devlink = priv_to_devlink(mdev);
 	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
+	mlx5_drain_fw_reset(mdev);
 	mlx5_drain_health_wq(mdev);
 	if (mlx5_dev_is_lightweight(mdev))
 		mlx5_uninit_one_light(mdev);
@@ -112,6 +114,7 @@ static void mlx5_sf_dev_shutdown(struct auxiliary_device *adev)
 	struct mlx5_core_dev *mdev = sf_dev->mdev;
 
 	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
+	mlx5_drain_fw_reset(mdev);
 	mlx5_drain_health_wq(mdev);
 	mlx5_unload_one(mdev, false);
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

