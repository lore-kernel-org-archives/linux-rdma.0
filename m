Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555061;
	b=bPvmMwiHdYnvCMMEoH/o+gM4xXSFZG3wrJODpWYdlaoGp5EWDVzAXohqJJDUXLCHEY4B
	 Q0xtkydIgBrfMhYAaF4K5sd1iAumtLfQchPtUbwTSZpNekfc2G8JM3Cr/xZZj2YIT1ujO
	 i0UPYaKhQ2UsWTzXE1rBO0neNpLf+ibOeGwCZ9p/wu90RWT596dMG4Th75Q5cSIZbQGSI
	 eeYCwbW52/5J99cjQ8CBQiWvOnXbMY+b3GiHUBAzfCU5MaRPC+FovgFRY5iidL85EayPV
	 mYZK9od0rCfTKoxzFrTXRASAlfue1HS2OOCXazJnUTL3jrsR+PefdbDdydU0N9yb8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555061;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:Date:
	 X-CM-SenderInfo;
	bh=PlhrJ2Oxn7GaZG/Vc/rG4fNLsXmpf97aprG9GG6OPiQ=;
	b=EBl+8DI3S5gsnrIXtx/9HI0yvRII/oHFPNgI7werNflesSL4zjgyX4wdkgUy9ajJ5ghT
	 tsyZ3yGFKTWvuMTCJ5cMB8yF8R67EflpAnKdl3DrRaJPkvMZaKkkWQEPltpD0HZh5GNDq
	 nMytQMpbV+57RSLkcnJMqRoj4cVW8c1bxvBBIwyDbGwgpe1DTelqeC0UY6pBJe4vUajqP
	 S9jC0hlw5a4pc6bQ5XACCB5nO5OQIBA4vbOmeMk4v+jfKwhkBGn4B5Snufrw2jp50hTiP
	 PqEX4dcOu5yrwSBClyaEa7V+LM28R8UkIR3at40i2qVFRk5rCc7Kn6a+iV5hAQtL7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CC5606A31F;
	Tue, 29 Dec 2026 14:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowACnMFyrxTNriVYoAQ--.608S2;
	Tue, 29 Dec 2026 22:37:31 +0800 (CST)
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
In-Reply-To: <39ca29ae441270bcbefb497fcec295b33cde1b22.camel@kernel.org>
References: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
 <39ca29ae441270bcbefb497fcec295b33cde1b22.camel@kernel.org>
Message-ID: <179855505165.1695755.17468210497823354544@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowACnMFyrxTNriVYoAQ--.608S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtF45XryUXr1UCrWxWw1DGFg_yoWDZFc_Wa
	yqkw1rCrW0yFW2qFn0kr4avrs2yw48uFyrArs5Ga13ur93AFn5CFn5Xr9Yvrn7Za1Svrn8
	Cr9FvanF9wnF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbhkYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4II
	rI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5XwCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jOvtAUUUUU=
Date: Tue, 29 Dec 2026 22:37:32 +0800 (CST)
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

On Mon, Dec 28, 2026 at 9:08 PM Allison Henderson <achender@kernel.org> wrote:
> Thanks for working on this, the fix its self looks right to me.
> Reviewed-by: Allison Henderson <achender@kernel.org>
>
> Thanks for being clear on the testing.  Per the rules in
> Documentation/process/generated-content.rst, could you include which
> static analysis and AI tools you used?  Just a reply here is fine, no
> need for a v3.

Hi Allison,

Thank you for reviewing and for the Reviewed-by tag.

To document the tools used:
- Static analysis and verification: an internal C/LLVM-based memory-barrier
  pattern checker (BarrierCheck) to flag waitqueue_active() after
  mutex_unlock(), followed by manual source review, LKMM herd7 7.58 litmus
  checking, and arm64/riscv64 cross-compilation with GCC 13.3.
- AI tools: coding-agent assistance (Codex / Gemini) was used to help triage
  the initial static-analysis report and draft the commit message and
  changelog; all code changes and analysis were manually verified.

Best regards,
Yang Wang

