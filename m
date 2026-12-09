Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832572;
	b=UtQTk6PrqxH/62eUgM60K7wmohsExy8F+8RJxUDQGTZBEv2CbYIHlP/aJxx1xqbr7RF5
	 GRQdigadp7hNsuLwBqSUa8nsDxDrToFIM3HUd9uLFWCCI9tG8AtS3nSZInoCsN0MlM7y9
	 G4xkXm9eAVSCuG2zDuE45rhpcjGnZRjlGsAO431wL/EvMJwHreAg9WttolCwe5EgPF+tC
	 PI4tM7WG5eO4/7SYP8K6aFeKXZ1pKugXJwaJ1P5t6f2WbM898c8zshrxl209cLJJPg4u+
	 qEqsEdypEjZEEnPN+Mzt4BFLRv0yZkjUK/iq2OeYA4asBOGw+sRyU7FLyjNrTrddbeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832572;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PyPc7MccWUHH6zH5Wh5NzDPCu3ZZHQnKckR21CN6izU=;
	b=nilMJ5FyK21GwNY0iPg5wEp2uhqxTmrZxJlyIMG/iqOLa61Sl/Gu/PLoKDPBzJF241zM
	 dE/Zsnd2VX4k9KWJ9EOq1elWf5x67j1sh/lJWR9t0//U7jh9b5aw7SWXrBQgg2JBDE6BN
	 ezqu1kkNgI1QEyJChstcddJBQMe0BslEuB55/2mn653l+5jizQnlikJVbENqjygfP+Lki
	 8GSuLtL+bMBP+mM2qKvvqHWFmbeHNGGtFBkR7wuWQBGdBugGLT+zD45qom0vAOwMx5IKd
	 UaUyEVbnEefYrdssETM/PCCV7J+Er8Pqd/qWIGJYl9mRyoCQMfOqSeJCNKDSh382fpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ktAnFLr+;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5817606A6A3;
	Wed,  9 Dec 2026 16:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5817606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ktAnFLr+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832570; bh=3gMDnDVTDT653EiPtixPZVvz7z9iMTaaU3Hm2Iyyg2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ktAnFLr+fPE3XqXtzukz0GRscomwRGTHx3SmpGVutzT4OZD/w3cfaQHln2YAiNID3
	 O1pO96NGPGN29/EaYp3AH5B+2WAGFWdm7f0QneHHesmnCCgwVwR9wHuSrnTJRxrX+T
	 1oZhVfhJfkZ5/JmTs79Ow6SgBiGh8FrG64JIugSUWSHHUtwCHYXm/3sKfb0G7A/DDP
	 p+wJG/Ds3nMZeHUsHuRk3UY6fI76Q1D7BiA0oVUtlEMaCX+ZF/wQb/eI3kocx9uR+a
	 yBazsGgE81UuaedxXvAwTpKsTG66gkdR4NtrqsrhfKgzB7M7ZiNykwRuIKrfb8rQhu
	 MyoQIbhgZfeiA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id DF4D944C011A;
	Wed,  9 Dec 2026 17:09:29 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 6/6] docs: networking: describe GTP-U TEID partitioning in TC queue filtering
Date: Wed,  9 Dec 2026 17:09:19 +0100
Message-ID: <20261209160921.274900-7-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209160921.274900-1-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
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

GTP-U TEID partitioning steers blocks of sessions to RX queues with a
mask on gtpu_teid. Document this use and the port the key requires. Also
document what happens to such a filter when its queue goes away.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/networking/tc-queue-filters.rst | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentation/networking/tc-queue-filters.rst
index 6b417092276f..c664dda41754 100644
--- a/Documentation/networking/tc-queue-filters.rst
+++ b/Documentation/networking/tc-queue-filters.rst
@@ -35,3 +35,20 @@ queues and/or a single queue are supported as below:
    devices, TC filter directing traffic to a queue have higher
    priority over flow director filter assigning a queue. The hash
    filter has lowest priority.
+
+GTP-U TEID partitioning splits the TEID space into blocks. One filter with
+a mask on gtpu_teid steers a block to its own queue. This helps with
+traffic that RSS cannot spread because its hashed fields barely vary, such
+as GTP-U tunnels between a few endpoints. The user plane of a mobile
+network can then place a session on a queue by allocating its TEID from
+the block of that queue::
+
+  # GTP-U TEIDs whose two top bits are 01 go to queue 1
+  tc filter add dev eth0 ingress protocol ip flower skip_sw \
+      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
+      action skbedit queue_mapping 1 skip_sw
+
+The gtpu_teid key requires UDP destination port 2152.
+
+Reducing the number of channels below the queue of a filter drops the
+traffic of that filter on mlx5 devices until the channel returns.
-- 
2.43.0

