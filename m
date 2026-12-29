Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523930;
	b=QYJJo/fKFExvlQjRUvG7jzET9S8Vh/I1m88qB+bL3Mw3ntPjiPwfv0ZmnuE8gT5kUPxS
	 RpJoU8TrRZ+aLpEN0L9yPjo0M+CxUl1LYh9ES3hTNu3uVgAalk2w4Utv3MyYdiFlP+YbS
	 DtRkfcoF6qMdyBYiWVl+Nfj/zaT/Wnm8gc14vDYmNhW0NW/32bDOWa4X7QkA8w6d+P3kn
	 5xyFhek+UYAAxpwLPuPptgCJHI08dvBWokxL6PbwOUfBlPC4Xhf+CM8JHyT+xaUkbVScL
	 j8Nl3z0FugsH6p4f0oLyTrJCFHGgV0Byd79+Dr9gLNaGk8/6jEKii7sbNVVFxKuoDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
	b=3Q5lOTtyu9pIapZKKj8BY3ZYlsS2pNf8LdHnu2LADV20wToB6FjYAJ2aMFgercLgn6tP
	 v5urAPBsppj6lCd1xjh5fMlHAI914wrsryyYpCRmcA3w9BcDKbBtw9qaeJyC8ibDANY85
	 USq4WnbwPxoi8QkOV/7N56swEUJqnsbCQxjTqHcItILTK0pn8OqbATV5Jl9mCGptDTF1l
	 DJNAxYlMgLE0qpwdNSqNdrOT5QU1yXRhcIh7V3RgD8crA178SBDvUTXIIk3r2D8gCadIO
	 VeEJYg4mWI0UB0xmqmGYakvz7H3FOVbY8E7zKofK+tkrN4l5PV7GjG11R7mp6cM01lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugWtIJnD;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68391606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68391606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugWtIJnD
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f23e273f34so2638273b3a.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 21:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523930; x=1799128730; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=ugWtIJnDZBVkh1cojawttNBq7rsGs/18Yjqa51H9ibgAa9swX75gruD3qYhIRo9u0O
         RbSCcPRPRbJ+DMsN4rTuAoNS3AQLEyeA9O7R+xUJ0ho81rC8KyQXnBUD7TEwrw1XGb9y
         KoTlnatKu6TZuUTssAFvet1E1YO5jHhajLZs60XD/zeV6MjLU81u1mv5ZZFo/5rANzT4
         kMgJkowxeNf05wDlXwPmBPRrtI3L0ZLsXzJ69c5VBOnUYxFGjHrWGCoI7MFck80CBlyD
         0kuxZ7Ob5O1h+NJfxRowZL3Y/jZqPglh4kfqdVwlmaa4ZHWg65DjoxxRjlFciOCQPeJN
         8hOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523930; x=1799128730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=1QSOpI+/B5diolgOTg/zqU6Zd+ZgOkGm0rrIG1JzyHThILIQ5Ro9g4CAoRv4sW9Q9o
         j8huo/qysUCblLQ687GtrZeX6N9L1Fd0vDG5fuGjm7W88rs7iLFaDuU3tkj9JV5o2Ydo
         L8hRKTRvbkH1ZVN0I4jJASgS2T0+iWWsx+N3zZifXQvAp5YMRsw1kDOkTxENKY6YHr8f
         1jcJB7dZF5YjF3cKsX6RirOP9lrOnsvWKFp3yJ8vGA1ybj87tnlXqgCIa5A27LhCWlFT
         Yr+oFLMdL0Cs20plj0BGR4yOQYQE1aQJHlZGZj2OwQZhcP9gCPFLUjcjgPGvH7Yj9TR9
         1new==
X-Forwarded-Encrypted: i=1; AL+hErEhSZAOKAoTgv+4rkjPWLomDC95BjVB//DOol0R8/tuLkI4M7cS54UHy38Gcl8vj26QwHVBQCN7YG3iKWxiwg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWZ7sO9oh2vAccUeEFopXQCvqZywmf0McDG6sNJ5tJPuO1D7oJ
	YDFsKd3xcbrGUdCm8WZeWmgDS0k/z8w7avPrV+lYmZaJInoKjwkdFPJV
X-Gm-Gg: AZFdTZevhBZao2AJQ+J4+DG+EooOzpMEIWaTF0ivRjwXVQSTgj9eZTbKcNCFm+5GM4b
	3CgeaRpNThiRF/uINYk8HwYU/0YnZ7NyrszTtJsSmEFznD5iBMcWwUjkLYJuW7VlI8V46KwVrk6
	DLE8gpUwxjzVoZde5CeczZWdr2OpbW9L5Q86yBUq71oZEIp8yEWAXTPC8kMEowT4ASUQZd65Mwk
	Dg2w6mVS3Ev4+eNNsojkg6hugQo9+1nuawDre+6b93OCvDmSLYdeEndoA7BFDFJkbVPb9cdanh+
	3JY2qnlZB8LWmtQI6j0BW5zbq9G3JaZ3CDsCHoKl8uEXveM4Z97x8gx45Fq36io+CsM8Nibk9SD
	wO5gXp93/csNo2h8a+8IBIG17mRFI4gPKx5pgukdUVbG5WsQwOmkTmK3IxzxiinVCInZZ6mN2fS
	4/tnBNKfgAQ/hGJWn59hfGapjt5n1hgdWGEhxISh+JT4lj/B8I2yuxF7XWzWwHLTej+f/UxaOWZ
	vHgoiIFRXKRQQBOif3gHPuY/i6UHKb1FF+M/gaZhcmd8xYeOfEimpt4I07oiwfuCj7B6zf3gT0P
	3qPJhvzKmUoIiNa8z74BYl4v4Q79uiRSdI7+P/KKarAdakL+seYFmtFHg0U=
X-Received: by 2002:a17:90b:1cc5:b0:3bb:f927:d8c1 with SMTP id 98e67ed59e1d1-3bbf927da62mr12805427a91.7.1798523929234;
        Mon, 28 Dec 2026 21:58:49 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm52158464a91.0.2026.12.28.21.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:58:48 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-hyperv@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] hv_sock: release sock lock before sock_put() in hvs_open_connection()
Date: Tue, 29 Dec 2026 13:58:41 +0800
Message-Id: <20261229055841.218990-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
sk before lock_sock(sk), but the out: path calls sock_put(sk) before
release_sock(sk).

If the socket is closed via __vsock_release() between
vsock_find_bound_socket() and lock_sock(sk), it is removed from the
bound table and its other references are dropped, leaving
hvs_open_connection() with the last reference on sk. When jumping to
out: (for example on a state mismatch or vmbus_open() failure),
sock_put(sk) can free sk before release_sock(sk), causing a
use-after-free.

Call release_sock(sk) before sock_put(sk), matching
hvs_close_connection() and hvs_close_timeout().

Found by static analysis and manual code inspection. The race was not
reproduced at runtime. Built hyperv_transport.o with W=1 and tested the
patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
20 concurrent hv_sock sessions.

Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code paths")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/vmw_vsock/hyperv_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe..7746807 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -427,10 +427,10 @@ static void hvs_open_connection(struct vmbus_channel *chan)
 	sk->sk_state_change(sk);
 
 out:
+	release_sock(sk);
+
 	/* Release refcnt obtained when we called vsock_find_bound_socket() */
 	sock_put(sk);
-
-	release_sock(sk);
 }
 
 static u32 hvs_get_local_cid(void)
-- 
2.34.1


