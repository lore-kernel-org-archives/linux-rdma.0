Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893217;
	b=Qy5ArEkUmW9Jzid0GaNirDdWDA58sXghwGzZX6Eki+pVyLuglvmGzdupjHVReEga5251
	 cVcQZRVLUG3ZRNxNJRSGHO8a+xvBKGxHvoaPC1Pa6pXEsqhGeZMqa1fhAmz0yOZvNnfj0
	 70GZNy9BnRhcm5NJ8Z03N26KRnHCdAa5RGqQpX4caFIPF01eb1xwGj2kv8LZRq09h72II
	 FZrna+QlWp1XnRXQQO1ep2cPadfGxLpbSU3IabcIs3RbPgIwvne0T2ZI3RRmojYuyxh0n
	 JFKBTr4rhf563FR9tISG+ndeNc1YbyJETktBbNR6tzzr0xeuceuRvm5fQJhspyuzdRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893217;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=+OF3PRVxI5ucsZ3sCaIrDk/chsEDhdf5OJ1HfSvrPps=;
	b=fX6nvL6f5uoWtx8/15Cg/DTOQBRwQTUCL9I48V0CbHvFpCukzD/hT2faPKcR8Dftt9U6
	 OHSPWWTxpKiCqsEaQ7a+0S2IDXo/RBzn3mm3MB8zOvNJb/IIjghpy1lRomHbH7pVQEe3h
	 5Bo9/zbwAUFrbUlssjvsij7kVe1fBkpX0FOckkvaNk4Cba/t49Ywy4Vp7KtNHaM0Eibk0
	 ph2yEE8zHrA81I8r1CecEmo6Md7Hi83GtMIO1jLgaclokakpjNw6Kvl1GrxgDeDvWelCv
	 EHOhrx6hBhGpFMlqU0hmbcZ4Tmlri6c8NrTonlDFdItwR13JQzBxOSr4J+ivpYFZsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6745E606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6745E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804343488cso10213895b6e.1
        for <linux-rdma@vger.kernel.org>; Sat, 02 Jan 2027 04:33:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893216; x=1799498016;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OF3PRVxI5ucsZ3sCaIrDk/chsEDhdf5OJ1HfSvrPps=;
        b=oAfjbMJe+QZ5w8yMbYJm+uniNmguvDg0A3lFnRrG4hVobabH0rJHTGMN8mlg0czoCd
         o6gBm0I0i9bPiWijZY5Sl2KdWBCJfizSwqYSIP+5l/xxYtl7Ek8cuz5kGLZfuXxKcLgO
         l5xctm0vBn4G6RaKxyUHfX9OOeNxJ6LKIv8kn8cBuWezav9mnvVJ8Ec/yDVcW5f2mGBW
         9CJ7qjDUEIAtoP2J5RlRmc0YiT1yILmCcadmBkd84O2eG3ldyAt1Qgq51RImdgIxV9NE
         D9f6yP71pbmFm8nQLdu/RtGmRqaFas3gUBzdMn6LFbGL0YZ7RVfWDxzyibwS3qMNLRyS
         elHA==
X-Forwarded-Encrypted: i=1; AL+hErHmz0VgDnJ788HlxZ3uSSAU8cjVtfnw341CrkfTwdwjIFHffVQnrsOipksQ/06RO3JAu3s/R1al6lFd@vger.kernel.org
X-Gm-Message-State: AB4q+uEWV70Z4wUYV/3L3aKnY0A+pUQjmTvTXeyEb7mmY91nP6Q/qxd4
	vyycuY3ZQouhAZnrUkpl92n1PyC90vdUQnNRTRZUz543tPft6zIYyfAFH2OjjZ15VBer65LKmY4
	B+xLYjphRAWZ3/rIsFQknACd+zlbS8iqC3xUYWXszNBdRcLzFIppXFLAY6us=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1703:b0:583:50dc:ebc7 with SMTP id
 5614622812f47-5892d698bffmr22527565b6e.30.1798893216406; Sat, 02 Jan 2027
 04:33:36 -0800 (PST)
Date: Sat, 02 Jan 2027 04:33:36 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b38eea0.2bb10d91.2b21c9.02ac.GAE@google.com>
Subject: [syzbot] Monthly rdma report (Jan 2027)
From: syzbot <syzbot+list85691056ec4b0da6f5a0@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello rdma maintainers/developers,

This is a 31-day syzbot report for the rdma subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/rdma

During the period, 2 new issues were detected and 3 were fixed.
In total, 7 issues are still open and 80 have already been fixed.
There are also 4 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 2729    Yes   possible deadlock in rds_trans_get_preferred
                  https://syzkaller.appspot.com/bug?extid=ccdb5058c3df2d94811c
<2> 1724    Yes   WARNING in rxe_pool_cleanup
                  https://syzkaller.appspot.com/bug?extid=221e213bf17f17e0d6cd
<3> 661     No    INFO: task hung in rdma_dev_exit_net (6)
                  https://syzkaller.appspot.com/bug?extid=3658758f38a2f0f062e7
<4> 265     Yes   INFO: task hung in add_one_compat_dev (3)
                  https://syzkaller.appspot.com/bug?extid=6dee15fdb0606ef7b6ba

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
