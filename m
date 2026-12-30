Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638830;
	b=5HipUogZKAzxGyR0s0XacR7XD0Iz3it9x+OMiAGDUHQlJtxdxXkWDHXjocZzCPrJfsqo
	 D6femjVfb29DiqIryhFBCKr1O0zt59LinvjZdSSokkSGQFOVFbI5uj1uktPWmZhlISZC7
	 Rb5dubuE2RimR+OMlMn8dZwqFz4+WiXEOr9NAZlDV7x36OQ6Z7o6P6wKl1AZ1UIojAPdA
	 O2mGeLninS/TelBQ1otQuB8uRaYqWr7hD9zEybOfo/D4b/ehi4EGS1IGXspRMUMMhfP3e
	 Jn2mMIiNRgr5nE020IL+OZH/ixnu+lDYzU+H08L+Cc4z2t2915OGL3gqzCpwxtgBc6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638830;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bLvbnPimrNWMQN7fAcQMsfK6MqlMgncvVVG6IMRHg7k=;
	b=Etr0UKdKuUktE9amOturpxyywP8RfVNCwOHVI5osN0s87KF+OvUkczjrsCeoTs9zziXH
	 NgRp6wakAlkzsL6lRRqqt+CxEUpJOKAzzenJUEyX901ZUagLEScDD8PfaV5LZT9PIopCg
	 40Eu8pzdmKI5IWHo6pIXwWjM3cR1n65Va8XUHvynpClAPIhUOb2Dk+Qr8HjWuoxA8N5iI
	 DgL/nJsWIIei9LGyESGJ00qc2t/MG4/PWmEHgEoH8jXdrWXSfROL0mINjY859EKrPIanq
	 Z3hx0Qz8iQ2tOEa32urTOHQVcUPvJhcsCXpxM1jbexGwiGqPtUYuZLo1QzJWRKAyY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e4X5l50l;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38201606A31F;
	Wed, 30 Dec 2026 13:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e4X5l50l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bL
	vbnPimrNWMQN7fAcQMsfK6MqlMgncvVVG6IMRHg7k=; b=e4X5l50lnu9bKlNGab
	+7omSyGHhHyWAmVUUr9/iwct4W0ysEZ/d+XQZS5kvkicuCAqXge06z6SuBHvdVHG
	6v3uvWQOeAr8YdvTS0idwwX7BMOrtyKcXWWUeccVun96f3ygd7Fgt/SDLTlUltNG
	3UtlD1+kRS7gtLSrY5nX8gzp8=
Received: from flipped.mshome.net (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v_DJDDVrX145Tg--.15974S2;
	Wed, 30 Dec 2026 21:53:14 +0800 (CST)
From: Sicong Huang <congei42@163.com>
To: netdev@vger.kernel.org,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org
Cc: borisp@nvidia.com,
	linux-rdma@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Sicong Huang <congei42@163.com>
Subject: [PATCH net] net/mlx5e: kTLS, Disable TX pool resize works before list cleanup
Date: Wed, 30 Dec 2026 21:53:13 +0800
Message-Id: <20261230135313.599979-1-congei42@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3v_DJDDVrX145Tg--.15974S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyUuw48ur4xAr4kuF1xXwb_yoW5CFykpr
	43taya9w4UXFW3Xw4UZaykXry8CF4vqF47C3Z7u39YvrnxJr4Fv3WjyFySvryrGrWkX342
	vFs7ArnxCrW5AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zE2-e7UUUUU=
X-CM-SenderInfo: 5frqwvrlusqiywtou0bp/xtbC9QtdUGs1DMspwgAA3B

The mlx5e kTLS TX recycling pool dynamically adjusts its capacity via
two work items, create_work and destroy_work, executed on a private
ordered workqueue (pool->wq). Both workers serialize list mutations
with pool->lock and requeue themselves while pool->size remains within
their respective watermark thresholds (<= MLX5E_TLS_TX_POOL_LOW or
>= MLX5E_TLS_TX_POOL_HIGH).

During teardown, however, mlx5e_tls_tx_pool_cleanup() invokes
mlx5e_tls_tx_pool_list_cleanup() without holding pool->lock before
draining pool->wq via destroy_workqueue(). Because the final pass of
list cleanup frees entries directly from pool->list without unlinking
them or resetting pool->size, concurrent worker execution violates
memory safety:

  CPU0 (teardown)                   CPU1 (pool->wq)
  ---------------                   ---------------
                                    create_work()
                                      mlx5e_tls_priv_tx_init() x16
  mlx5e_tls_tx_pool_cleanup()
    mlx5e_tls_tx_pool_list_cleanup()
      /* lockless: kfree(priv_tx)
       * without unlinking or
       * resetting pool->size */
    destroy_workqueue(pool->wq)
      /* waits for CPU1 */
                                      mutex_lock(&pool->lock)
                                      /* pool->size + 16 < HIGH */
                                      list_splice(&local_list,
                                                  &pool->list)
                                        /* UAF write to freed
                                         * pool->list.next->prev */

In addition to this use-after-free write (and leaking subsequently
spliced contexts), create_work can race with the cleanup allocation
and traversal to overrun bulk_async->arr[]. Similarly, a concurrent
destroy_work can traverse and cut the same leading entries as
mlx5e_tls_tx_pool_list_cleanup(), causing list corruption and double
free of TX offload contexts.

Fix this by calling disable_work_sync() on both create_work and
destroy_work prior to destroy_workqueue() and
mlx5e_tls_tx_pool_list_cleanup(). disable_work_sync() cancels pending
execution, synchronizes with any in-flight worker, and keeps each work
item disabled so subsequent queueing attempts fail.

AI-assisted code review identified the race by tracing list accesses
in the resize workers and the teardown path.

Fixes: 624bf0992133 ("net/mlx5e: kTLS, Dynamically re-size TX recycling pool")
Signed-off-by: Sicong Huang <congei42@163.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
index 29769fc99..4030bd8a9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
@@ -408,8 +408,10 @@ static void mlx5e_tls_tx_pool_list_cleanup(struct mlx5e_tls_tx_pool *pool)
 
 static void mlx5e_tls_tx_pool_cleanup(struct mlx5e_tls_tx_pool *pool)
 {
-	mlx5e_tls_tx_pool_list_cleanup(pool);
+	disable_work_sync(&pool->create_work);
+	disable_work_sync(&pool->destroy_work);
 	destroy_workqueue(pool->wq);
+	mlx5e_tls_tx_pool_list_cleanup(pool);
 	kvfree(pool);
 }
 
-- 
2.34.1

