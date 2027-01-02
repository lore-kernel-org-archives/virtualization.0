Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878789;
	b=qYcFkrxF7xzXh6GsX1FMyu9DMJekbp/uvO/F9RS+KSmlkarVWSD45MFKCpzr7qcoYjLK
	 J/lRh9KyK9UJOq6yteOmCKRBzW7sBWafU1dYh6cAzeXZIDdurBLGsJfDnUvcAgWYzorLk
	 g2nSwib8THucNZzIZcNzdzWomSKf4YyNeDUa/759t4KgddbzWD+cMLS0eaUL6sc/0tyF1
	 G163hlyVpvlGm73e+ILrssU/S1TSdbCl+RqImn1ILgUYP5V6NOEaTh3rioSCrd+GlSIKa
	 U8s72MNczH+DJdMz7LNTEznUqkRTbclLkhP8wAK1nKGYEQp9wz9Ha1hOu2wF5RHFfcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vF48Wpk7RSCCyFrLumzLtGWg4rZHi0sZ9CzL7mP2bKA=;
	b=CFAAwdLmjJ2QBs/1f9Zvt8GvzC1RwlCMRjcckWB7axPbI5FxQF7FJs/rbUpKkZS12TtC
	 AuHZ2ZGxtKkNAJ4jUCFPfb7RxP0akdaWw5BwOR1bmP7ojaSC0Q0zbb3N3A0wTOdsh71hP
	 GFgqWebV/dfGySaTi71/TaRoilMtsDiJl6wFFOIJ3jJQwumkK6MSmTjI8T7CnNkZQvnc4
	 knMZrrALJar6Av3keosnvBrb81zvgT2/2JnUxWeFDlLCj3hj5I4nm/sUEq5vJLdrftnUr
	 67prWszMRQPW98jgLsZmgHuIgPMFY1uuFz7LRRvk7a/nimBA3++vWsKUG/C3dMX/+CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJLCQqwp;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B17606A31F
	for <virtualization@lists.linux.dev>; Sat,  2 Jan 2027 08:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJLCQqwp
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa42d64daso15649073eec.0
        for <virtualization@lists.linux.dev>; Sat, 02 Jan 2027 00:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878788; x=1799483588; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vF48Wpk7RSCCyFrLumzLtGWg4rZHi0sZ9CzL7mP2bKA=;
        b=wJLCQqwpG6Y/Nej4p4wVasXmwZ2F/Z0i/7hQc5A7uxxWLkFXGyvp475pO2WcKrOOc4
         jWDIatSZc0DKT0CLxfAj02h5UUYv06LBCgdWWwHmk284Bd1QK6Zu06dlQQXyHI4Fd2v0
         NOhoxFp57Q/u9/xjA/ekb5A+drpPfNvH7fDUXsgen09Rm365JmdtVYpys6MOfqftzinA
         Te+fXUAyqX1lGN8Ci3XDrPHl+DZHFT3/tywYHtfyzV2Py2JOs7mmfmvgzJTvLjZEA9S+
         C1UMCg1EXlluirknImNX9mMsf5MZliwqE3CGNtUBfY+hCFfDU1glMr7qHc7kKWJ88eoQ
         PAvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878788; x=1799483588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vF48Wpk7RSCCyFrLumzLtGWg4rZHi0sZ9CzL7mP2bKA=;
        b=PpmXn5xjlyEL+0HFbEO2bQ3yZublmnGp4HS96TODLlm6XaH9mK4UmGYlZq/ZbCWp9n
         +mwaqDJkNeUxaNpy6aBra5jLVeUuSAndHg++DrSXwzHc47xoQpE35ocg341RAh/JkEgp
         hhCDcqt44Toh2YEMAUbjBHehIWNt+HsGX7bYGmfsrYXAz/x45MH9XC+oo6MvaSY6rfDS
         sZb8Mv0OH4T9n0m3/xXcrjYh0U5vLDqPGM57DPrLNK1CPyqO+ed+AgFkbBYfY81NmmWN
         r02+nR/qv401Ohc4jlrufGHCF9RyE6yFw4rN/Pc9Lha1RVFD9h94Le+O1RAoOcyvd390
         HgxQ==
X-Forwarded-Encrypted: i=1; AL+hErH3hAYbRlvotQc3jWXcvyZUY9GlxQlQDeaK4MCjxpiwugMctpU78ATKnrDqIO2ih9e4dvxdLCjt2Vos3izEEQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFfecv7YClYntyh+F1hrbBJ36k8jDSZlsyaLGUPsSoIjIc0R3RB
	BAf3yNyMrxsA6b7/XT56JZRq2/G2nSXm/ylSrXALonF4F/biOPlHKqjk
X-Gm-Gg: AZFdTZeLpg11AQFRIcRa4OQCEDwWaLBknmyqIWxd32mSZ59BVc7IcPJd6HAXSDmu59H
	0w9VNRcN4rOxUCR7N5LLot3JB/I9aF0SFSCcuZOZ89Do1NTQsWbb3yfkBMq6RnLf9X4bn/67Thn
	dYjzRTQqpa1LwdkZkoJ9xAUms9uGRPA2onUUvZQFA6CAn5mtM04EwDKcZD9HYcEV3tS545jS8T9
	+NDHXMOmnIiwETygs7N94SzFG6FKwN8nm1Ctl6l0JbeA1ec9Aegp4AN69t5JPKXERqv5hjXxNMD
	E/G7pubTYb8zDdLEBO4jELJ4Jmn/mDEdw5lcq+EaUo18dHZBbM3FBfVecw0T1tkaAmvsEWPcLJ+
	7Dlyp305H8YmKp6RZUb6PjbNov772gpyhBpEq9gVvB+Jz3JoVgVZDDA0J+PRXq8DUjPrJHDf8co
	6zf+GpNdFN4ZJLM1zIxx0tYDPxzqmkJT9dPo/IqQqJDgcSdIXmG5SGPdoFIkYLx+AOheKGHL9WB
	kAfht4HgDhFUhQG5nGyCSN3abIxk+Wdk89Ao0M3a4jOOXDyAB7QVgvY7BzI7P8uwIdMbDwpXf51
	CfYmJlrvJT0mSKl2D8oJoeEwwgMT1iN/LsOS
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr49867983eec.1.1798878788164;
        Sat, 02 Jan 2027 00:33:08 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm53551921eec.5.2027.01.02.00.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:33:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Sat,  2 Jan 2027 16:33:02 +0800
Message-ID: <20270102083302.642056-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <010001a2d44ffeff-e9f60ba3-f042-4ff8-a87c-1acec0797527-000000@email.amazonses.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com> <20261231214027.3330766-1-0xbeac@gmail.com> <010001a2d44ffeff-e9f60ba3-f042-4ff8-a87c-1acec0797527-000000@email.amazonses.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Jan 02, 2027 at 02:52:22AM +0000, Ahmed Abdelfattah wrote:
> It is the same problem that 803b45f83129 ("vhost: synchronize worker
> freeing on vhost-net teardown") fixed for vhost-net. Would you like to
> send the patch again? Sashiko is right about the Fixes tag, I think: it
> should be 228a27cf78af, as 5efd97e6f0c7 only added the parameter.

Thanks for digging into this and reproducing it!  I missed the
target_completion kworker -> vhost_scsi_release_cmd() path when I took
5efd97e6f0c7's assumption at face value.

I also reproduced the same slab-use-after-free on READ completion with
a delay before worker->ops->wakeup() and verified it is gone with
sync=true.  I will resend as v2 shortly with the updated explanation
and Fixes: 228a27cf78af.

Regards,
Yuansheng
