Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642537;
	b=nJOfi51skTb/MeuHyYPwUS7vMRhbO5InYINk61dyNESrKxvXaK8hdTQeM2/12ZWKy3gB
	 ggxzRVQTXJnDJV6zUpeVTPVhGRz1WcxtA7+K+5HYuTb0QGRS11xYPYrQAG2vyKxOrVVq+
	 e2La6OavEDXBtYLqs0aPwrvoWk4LPj+K7GZ8NiDqO1X53WHu6k4KxNtUnTYw7Lw3USpYX
	 8dZF1lOQ6Ecyyi1mEgrkn1rBO5+muZ/sTPj2QMLW+T/MSAi5xtQs0A6WNXFc94WQk+vG7
	 AqaDF9ZYUH+zaKfPeEo+NStPYU0zZ7p+WxxTGrqgjdgFwtHSURdR3b+lK1GuvoxZtkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=T7yxiAX73xwIzSzc28FU50A+mCCITORXtMRtWo6J0qm+aUWAc4Ve5+hSuXSXGQPHslwD
	 G3QKWeWKx+UGwj1yRPrcf8JTWC5Et4fGzUWdRBDNx2yt3KOye5KjJozseGtgOOT0yZ5bV
	 ihZoeuHNBjxrqPTTnjUO6loWwN3+Qu2qiv/Wbz4ksw5O6cKOVU7+fNruEfc7XwQhP35uG
	 iZMnCti3lMQeBoW6v3ge5ZTrOLh+QiiGQtjkQq5VnhJV9tczAXA/8WUBH1LWEQoi0S+Om
	 X0DNpiRYNYwGBLOJJUJTxqMKCGVtoaOlzNyXmneFwprE1ywuOU1rQSegY9zfTztZekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAKiojoq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3103606A333;
	Sat, 19 Dec 2026 01:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAKiojoq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BDDE1F000D9;
	Sat, 19 Dec 2026 01:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642536;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AAKiojoq+fbOVqNB9w0B/2/LF9GgezokVq9KcTFJoLDEk2R84MJHUQEYTsKwEv+rh
	 xK5n8MJ+X7AWLSCqpntjDBcAxYe5HzfPg0ESPZ1T/xrHjKjvcHx+UrPHI4nrL+jJq4
	 lDQIfi7nHYsb3IL1Qyd/eBuUVh3OgQ0z4VdOzDWTMJvqT4w/hbgDgi7HAyGktnuLFM
	 qcJuruGUp7B3zp0quZPyar/+Gk1as4b0vM+YkDef8SOC2zRfgfqIYKItTaLSZZ2Gtt
	 A8MtNro0KdKAIH9F2zul7D9I2POGkRupC6X4NfW78mV+PR9+WIM0DK/JgQE43sEwim
	 7Jt+EgP/lU0MQ==
From: netdev-bot+sinfo@kernel.org
To: hexlabsecurity@proton.me
Cc: "David S. Miller" <davem@davemloft.net>,
 Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>,
 Willem de Bruijn <willemb@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>,
 Dust Li <dust.li@linux.alibaba.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
 Hidayath Khan <hidayath@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 netdev@vger.kernel.org, Guangguan Wang <guangguan.wang@linux.alibaba.com>,
 linux-s390@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>,
 Ursula Braun <ubraun@linux.ibm.com>, Simon Horman <horms@kernel.org>,
 Wen Gu <guwen@linux.alibaba.com>, Stefan Raspl <raspl@linux.ibm.com>
Subject: 
 Re: [PATCH net v2] net/smc: keep the read of the urgent byte inside the RMB
Date: Sat, 19 Dec 2026 01:08:55 +0000
Message-ID: <179764253502.382735.5884614039441093690@kernel.org>
In-Reply-To: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
References: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
