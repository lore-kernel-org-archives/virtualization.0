Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094020;
	b=3AsohR4VFGKgsiiMhW6JlRlBXENfwzbmIg5XTiCJkHbfTn8p1OUO2n+oJQi7JWScY/3V
	 u2DauMBDWijaNG5wuwuDEjxJZVVQmSanVsk4o9iiIQA9MWWden1Cw+DIxg8z9I5oWuTrf
	 sxoiPclSCOT6dPX6Xqq8LJ9f4QXQrdmgfjvj2ysnBs3bKSu4qUJNVojM4FO+Lrhpz49/s
	 abmbdcrnv/4cl8VObwuvogMI3v+2pw32H7z83g7tRcZd3Up7n1E0obCaXv7nzONErFeC4
	 CpbRS2GxQkzsUjWu7I9iVwx8UG5sJOosMOIyW6YliKgJdA0iQHY+SE9auVuaOlvJNlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
	b=mAEz2CuQ42e+/3itp/w8WT4UO+8GgJ11tJ3qNnNjKT1MrHqffTtnYfFnd0J1QfxL/Mcj
	 w4TZPJ9ACp54Bo3OwBpXd8uns+K8JHpJUfjKOTZmT2jVoiWlejoMad8SZ1mNBlMMlDqP3
	 XyqPuOJp+6Phoga+GoeUvW7M3U9m39cBf+TmhF8IdKqX9vV+XNA4SanGEbHAzbWZaC80I
	 v+fLNiOJ8ZsHt+GhsswalRryw1F9B9GqUeSx4sCxnEegBrw46uMUSsmrgU3hpNHGpmmtI
	 lnNGnbKKJdMVtfpg3sTDOxZmHoWvUM1w1TCRX+M08QGoRsgcoBfuab0xprUQZOtrPMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boxjkGlp;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFAF606A31F
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 06:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boxjkGlp
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so3545490eec.1
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798094019; x=1798698819; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
        b=boxjkGlphwyt57UTYzfQ1LF2zZ+NljaZA8NPRQ7lGiKQtAeVJLCe1vaiKCWaoCUaIv
         5iUj1gtUUKdUXotQqNz7r/3J89mTJ98q8x5fd7XzEp/mezVcLldxv5O2XxBf+MPjHjZd
         +jCX2HdvS3BsOfcTmTEZEyPdUPPKbxqYeQqqMkU7CIZ7lYaaEG0FP4gTsstSFnJ3Ms27
         DkWaeZs7WT+HN9P7uKFaNigbWXyRVvdjpHRsBDVgqI2r1ykN4wbpSTA/JYFp47KQ4t62
         RQhdUkDtxkSOFlC55f1nV4q/Ny3Q6ycoxMPamTsgUijt+e6V1QYgm4qhp9SQ4JH7xFuz
         34NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094019; x=1798698819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/G928/pKFk2/7X+PiplzkI8u5xq7AYw2FQ3+huU5fK4=;
        b=E2YOPeiBz+nDQnADPiY2u27k8h6qZsKOu+NwDQhCBtaOjTMRiOpUhM0CleXgN3YeAj
         kuQyaG5b1KEqNaIfmE7keMPIcWZgYtERSdnD1iVpMLrL6weMqPQKwJnXUHzcymv2XEZM
         497WFJ1gK6zbsa9PKAUn5bxA/oS2TEi1Uft4gnHQXyVYc3LddadmWSUjUtPTYpDadVis
         DZQW242kfII3wZnCYxV7waHAZ4IrHgGuBDrIFvR09DH7NGg3BKzL+mSjFo36LlB2jxuD
         RYgtKC9dvT5KY0BXHRcQp3RmU/czWRXbLQS6ClxnYkryBsaogT53HZs97pwKgMRE12ZZ
         7nKA==
X-Forwarded-Encrypted: i=1; AL+hErHghaC5QFMarX0oKBalK/1RFMEUbUJ9LolPi0QGaMZxMVuNaxKogZmWIZC4KMb1vWGN9Oz4BywWvHL0gi8Q0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHp5yx3gzyfSMPUNp9wOemVVLKzHeML+K8AMxc+/sHp2hol7etX
	apI+oV5oYhFbZD+uGvNuBT2Te88KhUlkXHiApR/0KzCTlgwOLnSWtcgR
X-Gm-Gg: AZFdTZdqqXiI6+vf/unY91hiNEsI9AmekTJvnMuYQGieNKvYLlONSckNXe6CENHoe4y
	vj9J7GSvk5VJF2JK/9/6I3Yjfl1qaP2ALGaEx0oDAuxMXHEH+ThZ0ktZngsI1FUXH4wUaI006ZT
	bY3j63a7jbQm9Qw2hSDGcxP/6B6cCt3T681vTneSxXRrEUqoqz0V8FJc71soLSvfxkxZH6Q3gkV
	mTCsVw6XeS3BLTIbA5Y4HVaLtYIFPz76g9dM7FWLF5dJZnu9ewpGyshFbUgDqwuBqAPlvMjlEo1
	3TukPQ1TmXvimMUBBCK+CH85pIgOtilPMWoqo8gr1Q17zImJVAHyx0uwO2988fezL0fIHZK0Apy
	7z/lTxSPO3sW0L6iNV+p8ogeLLB0dV7Zae1dZjawpYHqb/pfz4ctUFkLAe3oxV9lTcjtjuWVa92
	+o7TpzXU7XBtNWYvL2bKDCf3gyYzJ5BSriEY2Ct1nFRLG/Ojdsczg4wuWsA1BE1xqOhnW67gPW+
	Zz6F29pdLXzMoCnbuJdpfRiEBK55qfm9+wKQOkL6f8TjCxF7xsr2BPX/Cjc9aI/TDp0wXBa1tVg
	dJHmqgKIdk6crT3tTacIssxWHEBhKq11ch+QvjneGbZ8pK93rszMgS2rKPWp4jUKF+7FtNcMyCH
	wzEIijp8F9UMZmJXdQ6o=
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr10907476eec.31.1798094019015;
        Wed, 23 Dec 2026 22:33:39 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50851489eec.26.2026.12.23.22.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:33:38 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: netdev@vger.kernel.org
Cc: janislacis06@gmail.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in device-stats reply records
Date: Thu, 24 Dec 2026 13:33:32 +0700
Message-Id: <20261224063332.369696-1-quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
References: <20261223083546.248970-1-quynhanhhh75@gmail.com> <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com> <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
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

Hi Janis,

I checked. The series you linked ([PATCH net v3 0/4] virtio_net: fix
out-of-bounds accesses and a heap info leak via the device stats reply,
Lianjie Wang, Nov 16 2026) already covers everything this series fixes:

  - the unvalidated vq_index OOB write is its 1/4 (including the
    per-queue netlink variant, which mine did not cover),
  - the size == 0 infinite parse loop and the reply-buffer info leak are
    its 2/4 (kzalloc),
  - the reads past the reply buffer are its 3/4.

That series was applied to net-next main on Nov 19 2026 (patchwork-bot
notification in the thread), so this series is a duplicate. Please drop
it. Sorry for the noise.

Your comment-style point is noted as well.

I am boot-testing the applied series with a reproducer and will follow
up on that thread with the results and a Tested-by.

Thanks,
Quynh Anh
