Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841354;
	b=rv7OCLKWMgfLxADQrDsl95av+SiR1j8FdgxU/lNwpJdIEETsVHW8ECOX1Ghl0azmWzWE
	 XOUllipJ2Lk1ySlbh8Ijm/AxGp72t5o9CExNLmOi1MSn6uTSdAM9Dswj9rmEiROqvpF5X
	 82r+vjdswVsHTaUAfmCs9bp80ByYjVRwpcuA4kGcz23dzLOyFWmL8mKOgwNESiwsnIzoH
	 7jXkjgb9QRcS/4FBGMYuHN9iTnH0vAOhBBEeljelNWGPQamRdXTYHgHI5Z0fIo9C7vBMG
	 9KVi2NzVWc0FQRJ+GwsYdaBMJRwnxkF0aHbilA30ptJXhVOTnEJCtOpLsvuyJZ5AXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
	b=mRRaZu9QMhdvZFYuwsdJTrXglTGtKscjFZTSuTUmYZDi5JU0n5VGx5sKNzKOapx14FGi
	 bKeOZ2VPBqZnQOhZYGOlLSKjLoHQ6oREVUVXJX6ofRL3TapndhmgACck5PatCyleX0iM7
	 4IvSi0jE1tfyPJIl6pb9GkCSr6bkNTo7V+oROhhBqTm0viU3sBVM9yY01cKqyOWMrWN1f
	 kbXPJ2VIUDmMwpMTjHspBN5bZRMjHxQp9hvzTVe/EFhXwbD0Jh8wEQEzFdQKHiqa2h0hy
	 I1iv9O743Jt8RZ+ve1tl59zoZ0vVp4qkkre40sxEmQGH2TAZ0YdlgzmHxvLRIqCxtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SChT5F7g;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E53606A323
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 18:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E53606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SChT5F7g
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4f14642adb4so697337b6e.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 10:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841353; x=1797446153; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
        b=SChT5F7gvRK5NCfQj/E0dfMKzUR0wTyhhRpXDxYbtH5gziOq1mSuj63FADYlefbypH
         8itMZH3wKJSLKdkMlG32SPk6hwxgMha4HWkJyxY3qSOrfwaFkK/HiWSVJjrbH/ZvNJgV
         5xlBvdGp3kxOtyWD2H9KooaJs9ekZY+08Y1RmGhpuXu2cqIwh/iyJRt15k04NTvu4LP6
         OzNYAn6q4wNjrqgU4QkRzEaqt1zOMw5GZsxn5eLx6UpIRBex5x9tLhOApjosH04h5Aew
         QlxZmXiLroKi6j569/EqCGoLylpb8t/wf9GOLfW77VubYHxLg7ok7nUqGRCYT3ixqWrb
         tPYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841353; x=1797446153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGj6dioM/G34v/TbPOpUk6kHz1pJlGN0BTlCUbmvIa8=;
        b=JcQXN1L79uWndbOeVfdjGCYYWNNYjEhWEKSE5MP47Gz7H4mwhuYxK7cQWYfc7HOqXV
         lKb0PmUHlRNnSD6x1rJ6/sQXkhfXWVjLJY+Sv3szSkXrPx79cv1ofPfxUDmOjK75ADEP
         K7+F++e2Hhd05o6tmH3bJHr7NWC9sGQUXfjuSAMjdCk53IMKPIB97PI4Bt8Pjq5gczRF
         kMO68SruBr5OOz685kLTYO04aa33PaiEOdE3cTaw1R8fvcQ2peM6zRP9WjbhjNxwpxDU
         MxTZ883l+dIPhdaZ6oOup2lGgMUCBXWLvwwfxaNV6R0OxQuiZxw4a6cojj/hMuk5N1Lt
         issQ==
X-Forwarded-Encrypted: i=1; AL+hErH7aN8DxPG1MZsCWoNctRdS3H6dJ7pnwKBz0khXSTwTfihYx8VkgzzdvH7PG/DHlZumTsbxApnrGFY29OMpsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhFjCIpULV9gg8jknPfUtNrGXkmkXdGZ9FUXZnpKYX0dVhlHAE
	o0K5EIz7BZwypztST5tBgNSO99mNvVj0foXQp42UW1g6fFDqmsnHjiOtxUUt0TML9YU=
X-Gm-Gg: AZFdTZfswJr3cG55BHcy6b0dzmIZerO/ZdVDujJi+NvYeLu3epJjzzi0LbL2gALE6ap
	Tnpf1KveC0efqb9wvZi/V5z5F/PJ6+1EoyrlWXIHk+0Ua1G/gtQ840nNvaql0T4yT3P+dh7krXg
	+0k2FzSJoCsLq+giCU1MRp+yVdvRn3rR8HFVlVYZqvGTFyISe3CZFK3R4r1vAVh5qqpsTEXMrfI
	Hz0Wsa7neVUP6LIhnhAMSmLXX3zRAg33CyBADXwz/e96PnIWdmcvltmRKOhsD2pE9suynhzPtIB
	/9e6Up/JVbydl8vYh4j2trpHhGhEvzfjQF/mJY0sTrGllBr21Z6QAgtUGkddOVpPlAZLXxhgt2v
	iJDBVqRi44ewlxrazxvIUnAqjf4d4/y75Sl5VEo6l5nwt/1lHr5DqZPwTIkWOkIkwhcB46qczJW
	nEti02ueehNrLBrBJaaiQNBaIYILVU4HAvcx+PO7zjkm0jxTnjab2Y8/MUNg/vZPCsPLvxUXm53
	GDjujxnLp1NyaA9ekaKWTdMOaYOI7MxAop949sb00RMCwz0iXwtHhMKbtFfbzVpcHB3bMqUUrMN
	qePchUbtfPAjMsUxjIDOKoRhNGJaW9aNC0IUiDkPKjN2Wui/rdJMH43QKRHkaoZWXJn0edtbnfO
	tnWY2mfoRIT3c83YGPpsMM6XLVN7ZW1OhZMrs62oVcD1jQe/3vWL+UTVgeKAsVkxftQT1
X-Received: by 2002:a05:6808:4f07:b0:573:399d:d487 with SMTP id 5614622812f47-57f93e7fb1emr2718327b6e.65.1796841352908;
        Wed, 09 Dec 2026 10:35:52 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm2136306b6e.14.2026.12.09.10.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:49 -0700
Subject: [PATCH v2 1/5] vhost: report the IOTLB file as writable in poll
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-nowait-vhost-v2-1-4fdb58124b3c@kernel.dk>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Jens Axboe <axboe@kernel.dk>, kvm@vger.kernel.org, 
 virtualization@lists.linux.dev, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

vhost_chr_poll() only ever reports EPOLLIN, for a pending IOTLB message.
Writing an IOTLB message doesn't wait for anything, yet poll never says
the file is writable. A caller that waits for EPOLLOUT before writing
waits forever.

io_uring is one such caller. The file doesn't have FMODE_NOWAIT set and
isn't O_NONBLOCK, hence a write is only attempted once poll reports the
file as writable. That never happens, and the write never completes.

Always report EPOLLOUT, a write can always be done.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>
Cc: "Eugenio Pérez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org
Cc: virtualization@lists.linux.dev
Cc: netdev@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/vhost/vhost.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..9f145a9dc7c4 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1790,7 +1790,8 @@ EXPORT_SYMBOL(vhost_chr_write_iter);
 __poll_t vhost_chr_poll(struct file *file, struct vhost_dev *dev,
 			    poll_table *wait)
 {
-	__poll_t mask = 0;
+	/* a write never waits for anything, it's always possible */
+	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
 
 	poll_wait(file, &dev->wait, wait);
 

-- 
2.55.0

