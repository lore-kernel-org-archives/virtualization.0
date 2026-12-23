Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005404;
	b=OW3vGd+vmrCUQ3H7d1hENAQqQ0Cvn71kLx84sV8DyJ2Mm9Z8HeAjcWOo/4dn8RQP7xU1
	 jdLlKodOGrgRiuKRMOvTAwOr2Ct7WrILqolRAbRI17af7ljQIcvo/MYUsYXcUWJ/vPwC2
	 7IcRgyYtqdxFM0hsL98N+AZzl0BARrpdawfCdCNkWtm6mEx+5XU1k4SMyb+psW1x+gwsp
	 FQ9M2ulul9XHK2IkCq7xDOWQhwW50AlDY8N4yvkghjTcNROtlDNtg//ZZyKtdUiVQd0/3
	 5vTLurrZ4TiE8G6XfPBtDREc7+zFH9vvwiuWSRwpFcSg+5hrcVwrxWP4xGaiKokHO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cvlgc50MwJPU0qw6qYy8V326HTiAsQsh78Ucji/19wQ=;
	b=NJzNrOkEYlhDKfL7WLrtbjqjKoZ7aPnEgojbCDfTTEInp9MZZ/4HJlzJN98eqZ/1wvzj
	 I0ZKuzjYQKIMKQ5Cxzr9nSu7MFUtZdiejPOPfofmKn6JNLLt7qNKHdCqCRUz2oAEqXMdO
	 dy6yMZeNLv3Q1z3ZIEy/hEpG28OlOz5Kxe9Ln0dBA/tZVS82B53BFtbTfvNQ1xQrNSxID
	 RB8X+e1phMc0FtVtU7jkqe3AHIAmP0MqrgJz6OdaDz8c3xQS2+rWtvUt/7Z0c++6ArEUm
	 ZPJMbCbQODo+wNKR3+zFlce5fYlmPgxqbgH0NKjv2WKW8HVWGV2D9JI1+9FqoUtF1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0Wx7TiO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E20606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 05:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0Wx7TiO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so14729845e9.2
        for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 21:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005402; x=1798610202; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cvlgc50MwJPU0qw6qYy8V326HTiAsQsh78Ucji/19wQ=;
        b=v0Wx7TiO2lVV7Kk163PK89MB8yGt+7Y1lSgAmaQ1GJkoNChrnHfDrHW5azInPRlgqo
         4t6qpzYI/4ZhAfJGkvZuFbFph+F8rRc5wsB7GC/jnxikbiUzJaefA1kUvRXaCN4Vv4BR
         sespeTj4UBbx1rdj7zSrsAVlAbIHzx/weRLTwxidPgqGRT+1Gcxm/yB5Nb1a8rrH7hlg
         sK+Trsu6OSe46zGJ/2zLoBT6kIW7QKqUa5x7NYHkOexeagG40HGzBpbkGc2o7fN7O2k8
         +hRvLUoAhcQjsY4Fuvr8KIBplTmZuU+9PzHYEP36QXbCDOoFmKxR5zqIl4kgKvM4lki0
         cPxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005402; x=1798610202;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cvlgc50MwJPU0qw6qYy8V326HTiAsQsh78Ucji/19wQ=;
        b=TJ0mS72Y9u4tgyXULB+/uOvU/X/gjnmxzrg9wiV60FOaBtZ1RO8AU1tQP64L4BApiG
         dnA7jYWfpB4ydJlmcX6A9Qa2Njw4GMRfKmjd0OeZr06Lr93IkqRLVES0uDWk3HVKRxeW
         QMgLh/6NnbbKBUV0tRsdjJkcJzSva9FLHxcm4ra/P+QcOX+MD4O19/ixDxVVcjwFh+Kx
         mFcJUaPMsJu2Sy2PNtcl0fKx8Uo4DWCUv7laZ1JeP7T63tpE/8zVdD7e52uN3XetauFg
         +j7OKUlHixPz78HLm7FirN5HOqXEhzOGtf28suvseWeow959bLs0PQdTnvqJMNd4hYnZ
         XiXw==
X-Forwarded-Encrypted: i=1; AL+hErE5QOwsBLGGmDzGdadxgHBGsmgSPmXNQst5q3jxKN0kBIhiDdXEOZLuPW3vo/vqH3vA+lXfZn6eoIO8RK6tSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqgeaAAMXKnMFOT8U9WUhtHuw/7OJ2LddlcrGJ3wNHnoyE5GGQ
	F9wXKcnKWs/iEK7kLuda4G28I38NlNU4RwjY7ED2Ij5ttT2C7/dH9UI/
X-Gm-Gg: AZFdTZcdQQvpZ0of8IcFXn8CePpFm6coiv6AL9wI5Wen9nLbjuf8CfFBRaNp25jDhg8
	/+rLueM48besOIBMwYxMIVqsZN1jcQTUOQym3JKKwbqvGXiGsjA4GD46RDMSopCcqG3knLoFGDz
	yoHiiitCSX2rYTrOxfTAkTJq2Z7XmbSe18ycuwLfCczIlejOHY8Adt4v66nCsetldgdGmOkx2YY
	pTDZQ6pwNuFbo8y2vcAwwIEi3StKzW8mOs0LcOluE5QntuNBFpoG7QBGq5amZXkuLlijkjjfazx
	wsVOw/pPmrXCWVPz5KDCbn2taepBt1MDmiZsNX2BAXj4SDyAzDVW9/icuKHBAXZZpHWxFf0HInI
	rvOku4ALQQaCpzQ35I6R5+0q9CfentRUYX5XSRFterlRWryS0P6HxiSN6afgaLPqEhyU9gVoIzc
	qpcjbWmoZY5XHFdCeXrDnT29rf6qeSoLhArCZPNhlSnN8HLRdmGyaLTqVEywt1FYTQD2vUU4B9B
	Lx2bHgmCyng2sW2tWPYJeqV4lyLaACJkuQ9stE9tmpSJok91UrLuGad1NU+jbd3iTlUad4DMUV/
	oH/+QHi/ps/4SotFaPjy3gfUhJQpElhF1dXd7qv2VE26ME+9lovZaA7jxz/6LugW4U72bfD9XqA
	gXZTuOoRi7XpdhxjN8nkOz1v1vFWvSfYR2zZwbA==
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr77288085e9.15.1798005402061;
        Tue, 22 Dec 2026 21:56:42 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm161535605e9.4.2026.12.22.21.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:56:41 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v3 0/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Wed, 23 Dec 2026 06:55:53 +0100
Message-ID: <20261223055621.431448-1-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this patch, you must first apply the patch I created for a
previous qxl bug that prevents you from doing anything in the WM
showing different bugs.

After fixing that bug, following an overload of the X terminals,
the system would freeze after a few seconds, displaying the message:
"[TTM] Buffer eviction failed" approximately every 15 seconds.

Before, I created patch for same issue, but different approach (ping
every 100ms to call qxl_queue_garbage_collect()). I investigate deeply
and find root cause.

I created this patch with the help of the AI claude Sonnet 5.5 and
Qwen4 35B-A3B local.

Link: https://lore.kernel.org/virtualization/20261122151629.223013-1-megia.oscar@gmail.com/

Óscar Megía López (1):
  drm/qxl: fix lost release ring notification in garbage collection

 drivers/gpu/drm/qxl/qxl_cmd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

-- 
2.56.1

