Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753236;
	b=5VJeG6eIa4WJ7NsawEzqln/6+nxeAZJlkWVbyz4siMKWSDPRZELYPn1NgvfukGGVa8pA
	 ft7HzpPfOxIKKLGgwLNmHyPckkTbI8T68Opf8tz7++FXEJAb55av0Yl1EbuNO7BGUgLxt
	 xb3dAtwvfeujx+XMUzwHDrRC/osi2jy7RSA3Z8QX5GBuU1lf12QhzdKwxWAK0RHUsEk1K
	 UGZuB2sW4z9cq2BXdoUBXjSwqm0c4O+x19dm3O6DEEDeL9j9pQnT97HbAz2N0rhbb0NQY
	 ME94SZYm15Bnia6/h19ibgRcr6RS2W+PqYjSX2u9H1eUJ+uhS0ITHcRChPPZz/HK/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
	b=jJwVBjUEWX6+UgnJChDzql62wIYLcWBGjS+cA+OjPR70dGv8Qt5xKDVK7wpv7g46rx/j
	 Rr4enRv4kiOCGblIoAgmekrOvl98XElQCuOm9KBpHk1YSBx8z9HAsm3puT+icIgr8kzIq
	 4a/6+a6rW7ZQjI4rcZtITYU/6eupbUvo7ZE8vjo00l1AIeyQdnxxLC+Gp99REM5Plnl9z
	 E5Yz0kXspRp0S7sbo5YdX+sDZ1tnBB0kMHSWU4knqIoIzxMGhDNeUxAQRKSreIYevA3T/
	 d6pPK8yBb0acKfmHOfrtfWoxee9ZlzllZyhthtE1haDJNDyaAzxJAkfyy50lZ6R0gjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZi4dnYk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808B7606A683
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 21:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808B7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZi4dnYk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so14077776eec.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 13:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753235; x=1799358035; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
        b=ZZi4dnYk9nOr4tWjZS4fevhK7CjtcyK7JAdrcyOgprUEDKOp0S0/f2/5L36XgSXSxF
         5JRx7CMIXYgiSrH+Wk27HeLppYdriW1KtMLwv96SFmwyb8pHY4kzb6mQbQ1JaaqZ1sfL
         +zYYV94yNgT3bjGhFwwlWOM5USsJ4ViIvJSYtFeEuAA8B84QKm8/iXflE2zEp2J6WnhX
         X3XAicHXA6n8MdDAalDeyr4vedK6qXPm1tb+1iwD8ykyTxVRmCpL6VGy9IoHLFnJ2g5I
         SlW4QgD9n5cbbDDEH4YZVRHDCxmAAYffqLuNCzeMLYvsAdvXvhAK3yQ0G5SW3dMgPYJJ
         7L5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753235; x=1799358035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
        b=mrV7jO7HqwfOEg7yVfOhm40MeSwVWgAdg2C3WoXPoV2pdeqNbnfkGIQcuixrSB+oAa
         D1g9W7f1qEXiTHbwNrxHl2MJo93+tG6j22nkJZtSSbtFMnkXXTRJQedh8foXVgq1mARh
         IRqzb0F+qMeODVeyVdtuUWL7FLXr6+xE4JizD7Xn0IpWssGJt3Exxlc87qhyClJ+UBAr
         3NBYJpOlQjrvsvhysxUHHH8RB9FFVMqQHWUae4F0NLHozfJ5kv+TnHmFN8Fm/KUMJWKK
         HVdRaqzW55rzVTW8WxGMAR+jIVudec4vcGI2ixQD81XaDig5hLXu8fyMhmNks84cyeLL
         +njQ==
X-Forwarded-Encrypted: i=1; AL+hErGN5fi+UWF+7lbTpX0j3hgr27NzIuIF2UnTdFp1bOuDf9Fc7CthEy0ypO0z4+hzaJIFd63tJ01Bqborjm2Yhw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqhHLsTdFqHw7dQVTqeqaNwVPK2OHUjhqAV58KTBNpXcbZA0fo
	fDjgUC7Gtoq+bdB386ILtk/EpV8w0Y873cwqhvISfXsJMzTIFWfwnKFd
X-Gm-Gg: AZFdTZft+AR0Uz2w4EHGbHASBXYfbDHBJfu5bnsaJ1/eK0KMAsa7sA4HoiJPtRxZzDk
	UgVMPldgd2jFYCSUDib3YLkXqwRuH9XbnVRk5mcfDoJlZ61imLA7moeFqPXtJW8x9iz9Z27zcck
	tL08TYnQVLLriw4J9PcIIVM0zHbCxfStd/YPue94A/PN8HrNFQKDuz1MOPl1wbAIPrmLmCD7aJY
	4SaDjeZrfJ0zvpTw/zKbpYBovy4ZDwdumkNreukAedQlfYi4NEY2HpitxC4gq2j3OnGxwBDXZlK
	OEfjZ0UIvwPuokFFIhwlljgZnaFM4sMy/uErK0DpJFMqa9ON5+EnOxz2SNCtCUFl4f/RQYiJvOy
	e30IF2efB/HiagC1hzffjeVvawFnM1sepY1N06R17TYLMEKKXzWi3kwVeFK/ZGvNXdohs3RlCCT
	BAtvWTwjaGuz8Da+lCoCLwMI5Aqu9PL/RMhApysTUs35K0vZ6MOpJGWHEvfvZm1AGDEDy0c//Lm
	v5677RCZcVwy0sUJ7ehggqm1Cq8Z4vXJBEvZVnoezioJ1gzNdfcKuWoLqyhCYtlqV7rGrMFEsnW
	SNa8dtpG5TZJN7QIVN9XQPdKssfcqAGCmIE=
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr49995461eec.17.1798753235455;
        Thu, 31 Dec 2026 13:40:35 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm140283090eec.24.2026.12.31.13.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:40:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 05:40:27 +0800
Message-ID: <20261231214027.3330766-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231203145.3228893-1-0xbeac@gmail.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com>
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

Hi,

Please disregard and drop this patch. Re-checking commit 5efd97e6f0c7
("vhost: synchronize with RCU readers when freeing workers"),
vhost_scsi_release() already stops its virtqueues in vhost_dev_stop()
before calling vhost_dev_cleanup(&vs->dev, false), so sync=false is
intentional and this race is not reachable.

Sorry for the noise.

Regards,
Yuansheng
