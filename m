Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502203;
	b=G01VFRPSmY34zF4QRBVj7k1hJ1AIDgBCX/ljyquCUPbBdUuEKEuv8HF3mcgzHCfe2xp4
	 gDaFQ1mhNOocbfTuVGDhdFEWDgSTTHxvUlTH8MOm9lAF5EhEjPs6RXg6d+hlTDijb7z+Y
	 MVaiTzyGCXhUXC4Ruk/KigJYLOAiRpFnPljr5hLgx8m4AQf9tink/SDCYUVcwFUpob+z/
	 b1WwalHuIryiha3fE1a2NrFjlChSGFEF86eqIU90GjruE7ojyu4N6AaSg+jEvarCu5aXQ
	 Q434G8vZMNIWlfa9Xn4nhEzcje+pdym7hpawg8XT2dtl62YIx53lUYu1k1a4YpdEXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502203;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w9XwlLBDKRD36+IDej9BsZYLdbY4sqU5Hyx1Mzl09fg=;
	b=pM4OBRs3NN7wV/2EZw0AJlKdVWO3egdbnuwQbF4glY33RZ8QgVxSKthYa/Z3bkpomwgy
	 TvhUS13pavpSGzXAAUHkwrWDYJFCmlYv0AM99NeDKUa6UVow7cvFDwsyXL67j64Essb7s
	 X/FzmxFx8PEC4iWNDEHW8DZNW7a25hFj+VaGTnyQDDUK2uyHaAgFKppk1jcvzn5VhyDxs
	 NRWPycNMwvsLbxyF8SEo2RjmSdxbVHx/K7mBhNBzQTxAwpTTS5SaXQluOXsu3YCgRZvTi
	 CGKNbNK6rtjTdqw48WAeQ2JpWr+MfE/kITopJxSvncjwxCuaCLP2zrtJnMYA2ku5QCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=nlM0jIOS;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79206606A333;
	Thu, 17 Dec 2026 10:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79206606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=nlM0jIOS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797502201; bh=XZcn8jSDH0arjq632lVIvRukQWFf/83ktEdDAKNKvZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nlM0jIOSpgNfLxFi4M8zxuqnX5GeroiqGn+YeH09f/0C/kiAC4KtVocDzXgr7WOgF
	 KCgE1Mh70D9PRdjBaAv35iviz2+jcRP4oI/Swsuv00Sl7kTcngxDXqloc3DCq8BTih
	 JBjCvvIpb7FrgV7wnz1AxEPcA7TfvdXwdiv9oAD8+Ojs0Iv63MfuLzAGw/qnL4D4mr
	 63n45at2IIPy5Pgp4F/VpwA8KRYr0cTfU0PrLwq2O8plpY5T70MCo7lgREErd64dpM
	 0CZLLRwmxvuXY+smKtUT90uG6d9fzqyNeNcOBYQhV9PLuuzMZi+N5Ri4sElC56P3PI
	 KNn/b9aMAnUOA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id A7DBC44C01EF;
	Thu, 17 Dec 2026 11:10:00 +0100 (CET)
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
Subject: [PATCH net-next v6 7/7] docs: networking: describe GTP-U TEID partitioning in TC queue filtering
Date: Thu, 17 Dec 2026 11:09:51 +0100
Message-ID: <20261217100953.1155893-8-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217100953.1155893-1-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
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
mask on gtpu_teid. Document this use, the port the key requires and
where mlx5 offloads it. Also document that mlx5 drops the traffic of an
RX queue_mapping filter when its queue goes away.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/networking/tc-queue-filters.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentation/networking/tc-queue-filters.rst
index 6b417092276f..d33148f8a8ff 100644
--- a/Documentation/networking/tc-queue-filters.rst
+++ b/Documentation/networking/tc-queue-filters.rst
@@ -35,3 +35,21 @@ queues and/or a single queue are supported as below:
    devices, TC filter directing traffic to a queue have higher
    priority over flow director filter assigning a queue. The hash
    filter has lowest priority.
+
+   On mlx5 devices, removing the channel of a queue drops the traffic
+   of its filters until the channel returns.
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
+The gtpu_teid key requires UDP destination port 2152. mlx5 devices offload
+it outside switchdev mode. Their firmware must enable flex parser profile 3.
-- 
2.43.0

