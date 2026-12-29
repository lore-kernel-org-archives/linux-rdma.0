Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554732;
	b=OaUDRbotyW85mBGclAFoTQUVYAnIgmJFOx2AaK8CC8UToJAPs0uYztxnuU4d1SrIPu7g
	 +0CaGtCsBW27n8eqej1NwP7iXQIbcKDrBsm5jLPHbuVUm5I/fmANwdSlkibHNli/SJdEv
	 nV4IWhbyxaPUfL6VPe5zIBt2OY+87xX9fbOiwj+lTe4PbYF453pIx/T3K4ZbkS5RhgUsg
	 cvw9BWnOzrDucQt2YWcE4n8ge2dWO1+uK2EXN6xr3fDHsJj1e4rGiNgutaLUWuehIdyob
	 4YYqViTHMMeAISnqfb5T1VCqameQ1cwN9AD1stIYdqrUtWaJTR97XTssZm5OuPmwmMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554732;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ZN3DDrVyuorDEX7pId6u8xOcZV0/5CroidAkxGNR58s=;
	b=4QFHIPOEQBTP/xrYtIuqsjWdh/sQomI4Zw2K+i1eoFJFFUFbGik4vReqdXkmiy3VHe15
	 CEAgar51F72TTGBvlRhHXEeVJQVJ4//hVQI+yyImiaRtzAPCWaJjrbXJxqmXqp6JkK/93
	 WPbu8GRfbgnwwTnjxUoHVJ9ScjEbiD7CHyE8vw2e5Jzp6t8PFqDrTOTyDO/V9EaiiFszy
	 h2klUjVyeklHhOjwavDK7PwE+v8gpD4vH4WNG/J2Hm99jPjHfDfOprcdIPGmp2kngOKpi
	 Bf64MP5BuqhwcJloPHAiqtpp0BI/X8DrjMOjJNqWs1z1UHeY9CBrs6OL45KhoAJdqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28435606A31F;
	Tue, 29 Dec 2026 14:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28435606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowAAnsVxbxDNrv0QoAQ--.2801S2;
	Tue, 29 Dec 2026 22:31:56 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Allison Henderson <achender@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net v2] RDS: IB: fix missed wakeup in rds_ib_flush_mr_pool()
Date: Tue, 29 Dec 2026 22:31:56 +0800
Message-ID: <179855471601.1691034.5210300373908522644@otcaix.iscas.ac.cn>
In-Reply-To: <39ca29ae441270bcbefb497fcec295b33cde1b22.camel@kernel.org>
References: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
 <39ca29ae441270bcbefb497fcec295b33cde1b22.camel@kernel.org>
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
X-CM-TRANSID:rQCowAAnsVxbxDNrv0QoAQ--.2801S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOU7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr
	0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4Ir
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1j6r18McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc2xSY4AK67AK6ry5MxAIw28Icx
	kI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r1q6r43MxC20s026xCaFVCjc4AY6r1j6r4U
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8l385UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Allison,

Thanks for the review and the Reviewed-by tag.

For tool disclosure per Documentation/process/generated-content.rst: the
initial missed-wakeup candidate was flagged by our internal research
static analyzer (BarrierCheck) and checked with LKMM herd7 7.58; an LLM
coding assistant (OpenAI Codex / Claude) was used to assist with review
triage and commit-message drafting, with all code changes, cross-builds,
and disassembly checks verified manually.

Thanks,
Yang

