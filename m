Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644384;
	b=2e+n8riSqARaZoc7YZV3dtYCVzy7OmK2fFa4Ks2fA6uRdW3Dt2VMw3j4ewFZL4FZ/6Dc
	 rogg5OevG0spaqaBlf947LOLHlK9F546mOBX6fQxcbk5OFkn8qEW+6CBje5FWRe4ue0ba
	 zkaS0oju3NxZ2rpdXhdzjxFmfQyYgTtpmcMUVqCGC4G4291bxbfEn9SqEXObD2nWDMQ/q
	 MLLOqViP3adZYMhsBbUVhPdTH8IgW4uQFmA4cUghO++GGlA3mo+VmZ2l4qZUJbkwc7q9N
	 AQui2Ca0YG9vlhYZPkBWp/yUl3Vg09H8BU/4gP4Acz73MCy/BGm2O/ixxUWTHPaVNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AGlaIMgxf+qeTBrCl6nY4AXOHbUbZPBQCpeMteLHoVk=;
	b=yRzzKARIxIeHvYl+ByJsky57xAh1EgH5EhoJfhvbFgZudTifETQQX7VQZiQcOxsXILFS
	 25HEtgDu8gggYHNc5XFtiU5njPtZMxAuogtpgvmB5HhABvELvf4ZUpY/wkK5Zv2xgZd6n
	 8iLiw0NmDQUgHHjJvavIjP2QZ8flDgZ3AcQ9mgKHcg14mnBtvgBu1CPGTznf2TY/o/lV+
	 8CfsSrcBGX1JogLV/HHnheNoxRDv0xJ1zo59foh/HPZM2FANS4X+lghzVNZkPGzY7I0MA
	 /XZTYrzwRUWqh4GVsS5UeZbFVROMUjlJ259vmbtY8q86QtQRapFMZZAn9PeucBXk4Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx+saCHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB6B606A330;
	Mon,  7 Dec 2026 11:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx+saCHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2EF1F0093B;
	Mon,  7 Dec 2026 11:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644384;
	bh=AGlaIMgxf+qeTBrCl6nY4AXOHbUbZPBQCpeMteLHoVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cx+saCHteeisUitr5KD+7UVwbCkzeJtFmZPq+I31e19KTWSi+qwcZI78DY06z3CDy
	 IozYhrPwKGr3qkopsgmzF8dz4KDJ6d92p2GM7+84QdcSfLHxYNZwnLaoRlUeF+SO1X
	 RqnCgTJtAOqh+P8bP/qGtQaoEBvi+umf3CbXZHYO94bMH2qDB9EEW6VlweQVOlRI1W
	 sEH8W79cD2jc5mwmL2RzMPiBnVRhDAK7R/LcMqbTw2I9oIrZunSYKh3TBAJv7oB6Nn
	 9XENo7WeY2EpwRC1ChhNJUvoKsSLdMzIsEYp33rr60R8VMdp6NY7Wl8k8CAMw96WX4
	 zOM+bU/+YcEYQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] RDMA/irdma: Do not set affinity hint when request_irq() fails
Date: Mon,  7 Dec 2026 11:51:08 +0000
Message-ID: <20261207115153.2995616-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207115153.2995616-1-lee@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

irdma_cfg_ceq_vector() registers &msix_vec->mask as the IRQ affinity
hint before checking whether request_irq() succeeded.  When
request_irq() fails, the error unwind frees rf->iw_msixtbl without
clearing the failed vector's affinity hint, leaving a dangling pointer
in the IRQ descriptor.

Check status and return early before calling irq_update_affinity_hint().

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Closes: https://sashiko.dev/#/bug/linux-5272c2f0-f917-4039-b3c1-86363dd949f6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/irdma/hw.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index e71089fd5f56..bee116e763cb 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -1272,13 +1272,13 @@ static int irdma_cfg_ceq_vector(struct irdma_pci_f *rf, struct irdma_ceq *iwceq,
 		status = request_irq(msix_vec->irq, irdma_ceq_handler, 0,
 				     msix_vec->name, iwceq);
 	}
+	if (status) {
+		ibdev_dbg(&rf->iwdev->ibdev, "ERR: ceq irq config fail\n");
+		return status;
+	}
 	cpumask_clear(&msix_vec->mask);
 	cpumask_set_cpu(msix_vec->cpu_affinity, &msix_vec->mask);
 	irq_update_affinity_hint(msix_vec->irq, &msix_vec->mask);
-	if (status) {
-		ibdev_dbg(&rf->iwdev->ibdev, "ERR: ceq irq config fail\n");
-		return status;
-	}
 
 	msix_vec->ceq_id = ceq_id;
 	if (rf->sc_dev.privileged) {
-- 
2.56.1.915.g69d5ec7298-goog

