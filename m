Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570256;
	b=X+m7qgYNLCbFSiEeD2Ca9AR26EAeQ8T392TNjhQUf7Ye/kMQOnuQgThztZwDFDCTlaI9
	 MwfQF1mEYmPpQpUlPQqVGSDV9KTYLDDxH8qoxq65V/NafFeiN9KSf6sZURgGeZKMvnmpY
	 ueBLWPBmzJvpUuWTNtcLsvAK1RGiK2OeLEOmY6TmBTp0+Whgs8F3U+ctMc1pw9MmLi8og
	 c07WpzQClG9q9gub1DmONv5t45gR1xOPH6uhAR4JrVv5fDoXHq3UYrTRqp5JTpHYo0viH
	 CsLLHCDKVuJipsnC6K0tThbNVgg4WCsfdFWZ7V3rJveoTFcjmq+fHhFkIZM+wyS3vSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=w3HJ33G+FoWiHPoNE0ddp/dvFs0fFIL/GMhLi73medQ=;
	b=A9Qruy/mfG19drvjwKufcduwrOviS4IJQG46Od1bAB5t0ZPYYy86NAFk8Q89ekYpBDH4
	 Bz7hKJ0pP9iemG6pAgAGLZ7F/U6vrc3Nt2lId4Dbqo/Ll6GaS9o+lKbWRdnvbeyOSrNMc
	 GXnESa4EajKcrkX8aUArpATb5COiNWTlljJ+f4YF1A8mzbDk3pzymwEr0mLhwWT9cbaFV
	 +Tsmyakasp6FV9c2FlXPdubzYTzelksbRKwEXxeQDOHpqFQhhdPOj5xfSTUGyprqBadFp
	 p38c83jUc8q8JxXQlLexqxZ6x11IpIYk1jgykwYGA3ahqvAs4kJREr/yJa8JYku/cpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7UhWq7l;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47716606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 15:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47716606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7UhWq7l
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so35294b3a.1
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 07:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570256; x=1797175056; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w3HJ33G+FoWiHPoNE0ddp/dvFs0fFIL/GMhLi73medQ=;
        b=i7UhWq7luaeKAXVQt23rakqHhD44Wf5NgIU1DMaKANwu2aVhCByDeXXCijmQ2sO8Y5
         RWjW3wholuV8Hjh2sDvUzicK5pDCUTAtUSUDaY8nLUbGB/NUBSFxFBD0tv1k9Of+bOfo
         w4yW33vyvS1SHdxXeoavkLM4c45U/2OTK53NXVBjhozzoumFY7kyKPDY0ycrLfScDt1S
         9LgGe8a/S37tgIuswGPddolyjrB/H6+GKtX1vKxGTE4mkLvscHLbdXTlzy1q9a/9ScdV
         WJaI28S1J5hXBdruV6dNcrcsj0lQVJObMwVeS82pAJ3hAzUW4pLpyVyiDQIkIyTOqSJB
         SRxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570256; x=1797175056;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3HJ33G+FoWiHPoNE0ddp/dvFs0fFIL/GMhLi73medQ=;
        b=oUan/j/ucU+3OGC0OFVi+9+3kPLInyoW+dAtOTWGvJc5Rl+tfH/4qf6S7TtxNwUD/E
         FZzRM/gAOC/alWc679H8jwwcX0eIROqLabuas3FyF6SFYNAPAvIwrcA4PW1U8fhf0XnA
         /0DCJeYVbAt33WF4+4mB7Qgfql0EO5zUlbJ/AJV19IYFJ2z9lm7GXFeHf4JxLk+pzZSW
         hZ9lmoc/MPIBWV2hhl4BtYqiESTWiySON+iOgfsOfoCetamts56l/Qxr3oJxzZ3TW8YT
         Peh6MyOVSbFdA4AhS6IDXWEX4u5uXG8wwoP+DRCXoZCgGIbffnLXAP83EEYmCj/8vACX
         O60Q==
X-Forwarded-Encrypted: i=1; AL+hErF6CY1Hy3C8XFrD2NmzLCVtxOvtrDCLLvVto5RzUvcCInBOkwqZRHYTgaqDz6oqf1+RXqh+f8ot+gUh@vger.kernel.org
X-Gm-Message-State: AB4q+uGezBn7G3JstOjhsqIioj48Rg9Ox7fq5h9m2PZgfA0ZXADAMtid
	Rw7y2HJyPb+AoTZomibRt2LsPBxZ/aF8at0LFOjbZLvH1qFsbjtvU4EW
X-Gm-Gg: AZFdTZeHWFEB2b2YaALOhUTJavyUUiZpMzQxH2er6Ig6AWHjOXRaoaPdWoYh+KvKYDL
	QhThizDHtCGiOor/sDUC0RUBSNtRxCUdUipd738wIXF+B+pROBcpbjL73yTHgDP0AoaCWpzHBrw
	kCnIKWZ0jfpCsD47Sh1WmLK1WtVB1JDtyhIz6zgWzkT5lsvGt8ZLVEzjd3axzmfEEdTk0sCjVmT
	Jws/gDbBd+GaoTanxk5gxMMdUpykXuHRj9KQFBEZzabtnoF1yyu6yawMFW1J/XgkIafMlM5q31S
	VjeSPiNu669LHxqMawe65+6w0liweQ8o2wBCW4if91kEHMgUeJ7oOrSeivSx2UXUW2K1FA0MHfc
	ZEXgXi+sgiZdhrG3XEJVue8ZTr5ADso5IqSZ7M3anREsxwBERExJ/93Pz7cD4coXwZjwjXgKWxE
	w+oHUfMAlSGP2fVA4ynpPw3pV+y8+nHCKuljAYkBD+1k69F926vE5G1P5y7sLhd9taQQoQHHJyH
	1NwDGUNOtUAdUpbOYOFkze9e1eUe6vABJsVIbwOI6v6Qzky2fOwrlx2Z3aHuut+jytjuxqi68NH
	X9Lq+JJCwO20JQwOGw==
X-Received: by 2002:a17:90b:3912:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b5e05d670amr7109011a91.23.1796570255623;
        Sun, 06 Dec 2026 07:17:35 -0800 (PST)
Received: from CanCanNeed-2.local ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm18248302a91.5.2026.12.06.07.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:17:34 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: mjambigi@linux.ibm.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v4] net/smc: serialize clcsock release against CDC
 receive path
Date: Sun, 06 Dec 2026 23:17:26 +0800
Message-ID: <179657024601.87770.10289400123103256144@gmail.com>
In-Reply-To: <16726245-1c75-4efa-b259-7d528ff58713@linux.ibm.com>
References: <179635082914.26472.6075133370101625319@gmail.com>
 <16726245-1c75-4efa-b259-7d528ff58713@linux.ibm.com>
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

Hi Mahanta,

Thanks - v5 is out.

You are right about the corking overclaim: smc_tx_should_cork() also
requires sndbuf_space, and the copy happens before the cork check, so
returning true there does not prevent RDMA writes. v5 rewords the
commit message to state plainly that the guard only avoids the clcsock
dereference on a dying connection; transmit activity remains governed
by the existing EPIPE and conn->killed checks. I kept the guard as
cheap defense-in-depth rather than adding an early error return, since
sashiko's review raised a fair question about whether the cork path is
even reachable in practice and I did not want to expand the behavioral
surface on that uncertainty. Happy to drop it or upgrade it to an early
check if you prefer either.

v5 also addresses a regression risk the sashiko review found in the
reorder itself: the cancel_work_sync(&conn->abort_work) inside
smc_conn_free() previously ran after the lock-drop window around the
clcsock release, which gave a lock-starved abort_work a chance to
finish first. With the reorder that escape is gone, so v5 cancels
abort_work with the lock dropped in __smc_release() before calling
smc_conn_free(), mirroring smc_close_cancel_work(), and compensates the
scheduler's sock_hold() when the work is dequeued before running (both
there and in smc_conn_free()'s own cancel path, which had the same
leak). The remaining callers share the pre-existing deadlock pattern
either way; I left a note in the commit message that it deserves its
own fix.

Thanks,
Qican Ma
