Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856496;
	b=zYuq8VJGmNcIyezfUwYkJsCB5umJTTHklWE/MlE0/sP0C94LY69owiCrE5dqyYvfrdmt
	 FeAJqAeV7a8Jbjuv5Iezp4UmSMJKqfzXefnLX5xEVbz27HsNNtX14nc3DnT0EXRYbccCy
	 AHPAOSU/y97VWUdUq3+fmVfs9/l3dcLYVPvXR/TyCO/FdvZUKWfI9BgvbrxSzftAn/ZkC
	 XjPt1AU7+oxfU3CVfUw/EwEw0VjRIL7meXOr29K2LPwvaIyGqkg5nL4rUgBSTnyuxh5Rq
	 itGrlI+y3MNgd7sSfooKbr0IjIR5xTbhjzTs6ndq92FLWLvalLI+qiYhgVu0tYNMQPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856496;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a5hDJJk7p+oNHi97mckTLKWybqiw2v/LLyKlBHOdwao=;
	b=RshYV0XSuSF97f4P7kR1u+Fj3H31FhHqO2aJLG0zNK7H4J6F08tkvWetosioIUEoZf5G
	 8Fo21ONervU/QK4TgdJc2m/L+BAHSzkNB1w/G9Un+10AatkmsQ4FFyucu1AL0/cDL5RbH
	 IKv9M5fOlut6iLd6l1FRdX5QCC2xAVkxcOLH0Li82zYYLYK4f4uybigutiexOIeLRA/Ip
	 4GXIukCeJCCs+7JNnOMPp8ekyziLLUJlrgB+cIs6cd7twHwEZF59H9+FHIDQzWYXvAWzj
	 9VSHpH4L+eWnbd2x8ExdMku/UWgvSYTy1gcaiTZxdFopfqA6ACESh9YeV4ANgE8MCsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjgcINAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A32C606A6AE;
	Wed,  9 Dec 2026 22:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjgcINAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420E81F00A06;
	Wed,  9 Dec 2026 22:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856495;
	bh=a5hDJJk7p+oNHi97mckTLKWybqiw2v/LLyKlBHOdwao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hjgcINAMXa7OfiVcfrvqr+VFfMx6gI1/j1aNg6LpH5HtIoLUd/Y8tjrrOfj091lsI
	 RGLhPPZsRlLjEh/szIbXVAzF4KajtY0+ZkS0WEdf0mylF9Pr+rjSqbWwgkFHjxInqS
	 /h28IT8VqOL0qjIxUfW9Go1/7tx0CpOGEXXjycPM0kk88BZGVL72Q4IL1RleaAj+aJ
	 WB90o0HBOHcl3kdFcIzYOMZBkqODyve+TSsMZIR0cEwDQyAIp3Ek72rFUFjbw9NfAr
	 90dndkXLMYQ10XSbj4QE1Pa3QWtHdfa6P9jrY+Uojdkt+IFtGTAI/2uTT2io4lgbXx
	 t8ZhkHwCD2dxQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 23:47:32 +0100
Subject: [PATCH 5/6] net/iucv: don't linger when no task waits for the
 close
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Al Viro <viro@zeniv.linux.org.uk>, 
 netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1389; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vApfXnqMTpflU86o/wSmeRa2NLUp7ScciqF9SBaoMjY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGdqT/14tFHl5NolaYeC5f3yo3zlDgUARb5Cs4
 6ffAEfTvq6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnakwAKCRCOsFbVPuyx
 LdtcEADWxvhYgSqoFVGNkG9s2DUTUC+rx0YqtanUiu8An3YbdPJOrlChPLlVYxjoiPUaMHsVS1r
 SzbogYsn2JpgF4OMN9HiA5l0G/DFVsDcP7z4Q9CJQvBE9x8RPujHMhMyIVTc0s8vyN/3z20XKCl
 oISomuPQi7W+ul8ARb1R2S6tK/SwlGbQzSX5dtJx0R8QvtEhTSHmcLfccvfsFDgOds4PGB1gYmB
 e5upyKRuVH1HLmab3XKkkj6jyFKGQOjM+sTiSbRAVZhaiG9nypJwnSTzmC9ArduzXh8E0NDgjMc
 wZoihQuJCx9ofhno7A0lQVuqF0TiHNovy+hsCHPSPbFPoEjpzZ4fENSwzzeBtmi8E85Celrd8pU
 Tza3cadq0iHG2lBVl1a7fPeJwwqTkWbjjW/thW9rIOQJnqO/GRB9Co1nQ0VVS3UE18XTCWyi+FZ
 E5xYTmGy6/d1sKTmq8Nr3lfVXWAqR8ZpPFtkIfvYLEF3r33mQxqCfHE9QA9371RV8KW0M6ElsFV
 9sAvbT/JK3Q4moZgjGs/hUmYfYsT5Ud6emW2IAnk/nr9Ko4cArFn8JZhIfGBskdmsk2XcDtoU4P
 eVRFHXNMuQTgs/2KaEjRA09RnkErDs8VUyF9NOLe3942Vm36b8Uu3FvFy+tFZEBAf0kWl0LnJRf
 8Qg0LJ4udKZbnwg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

With SO_LINGER __iucv_sock_close() waits for the linger time instead of
IUCV_DISCONN_TIMEOUT for the skbs that are still in transmission. Unlike
the other protocols it does that for an exiting task as well and no
signal can end that wait anymore. It also does it for a kernel thread
that drops the last reference to the socket, e.g., the delayed_fput()
work, which can't release any other file meanwhile. Nobody waits for the
close in either case.

Use sock_close_has_waiter() and don't wait longer than
IUCV_DISCONN_TIMEOUT then, like for a socket without SO_LINGER.

Found by reading the release functions of the other protocols. This
wasn't triggered and the patch is only compile tested for s390.

Fixes: eac3731bd04c ("[S390]: Add AF_IUCV socket support")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/iucv/af_iucv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index ce13fe3c85b5..9ff7d73312f2 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -428,6 +428,8 @@ static void __iucv_sock_close(struct sock *sk)
 				timeo = sk->sk_lingertime;
 			else
 				timeo = IUCV_DISCONN_TIMEOUT;
+			if (!sock_close_has_waiter())
+				timeo = min(timeo, IUCV_DISCONN_TIMEOUT);
 			iucv_sock_wait(sk,
 					iucv_sock_in_state(sk, IUCV_CLOSED, 0),
 					timeo);

-- 
2.53.0

